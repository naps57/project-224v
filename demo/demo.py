import json
import sys
import webbrowser
import os

AGENTS = ["ours", "greedy_smt", "llm_only", "llm_only_intake", "llm_only_intake_fullBudget"]


def words(var):
    text = var.replace("@@", ", ").replace("_", " ")
    if text.startswith("patient "):
        text = text[len("patient "):]
    return text


def load_lines(path):
    rows = []
    file = open(path)
    for line in file:
        rows.append(json.loads(line))
    file.close()
    return rows


def main():
    split = "dev"
    first_patient = ""
    for i in range(len(sys.argv)):
        if sys.argv[i] == "--split":
            split = sys.argv[i + 1]
        if sys.argv[i] == "--patient":
            first_patient = sys.argv[i + 1]

    notes = {}
    for patient in load_lines("data/patients.jsonl"):
        notes[patient["qid"]] = patient["text"]

    match = {}
    for pair in load_lines("data/pairs.jsonl"):
        match[(pair["qid"], pair["nct"])] = pair["gold"] == "eligible"

    titles = {}
    patients = {}
    for agent in AGENTS:
        path = "results/" + split + "/" + agent + ".jsonl"
        if agent.startswith("llm_only"):
            path = "results/fixed_run/" + split + "/" + agent + ".jsonl"
        if not os.path.exists(path):
            continue
        for log in load_lines(path):
            patient_id = log["qid"]
            if patient_id not in patients:
                patients[patient_id] = {"note": notes[patient_id], "trials": [], "agents": {}}
                for trial_id in log["trials"]:
                    if trial_id not in titles:
                        file = open("data/trials/" + trial_id + ".json")
                        titles[trial_id] = json.load(file)["title"]
                        file.close()
                    patients[patient_id]["trials"].append(
                        {"id": trial_id, "title": titles[trial_id], "eligible": match[(patient_id, trial_id)]})

            steps = []
            transcript = log.get("transcript", [])
            for k in range(len(log["turns"])):
                turn = log["turns"][k]
                step = {"verdicts": turn["verdicts"], "filled": [], "asked": ""}
                if turn.get("var"):
                    step["asked"] = words(turn["var"]) + " (trial " + turn["nct"] + ")"
                if k < len(transcript):
                    said = transcript[k]
                    step["question"] = said["question"]
                    step["reply"] = said["reply"]
                    if said["value"] is not None:
                        step["filled"].append(words(said["var"]) + " = " + str(said["value"]))
                    for other in said.get("also", []):
                        step["filled"].append(words(other[1]) + " = " + str(other[2]))
                else:
                    step["question"] = turn.get("question", "")
                    step["reply"] = turn.get("answer", "")
                steps.append(step)
            patients[patient_id]["agents"][agent] = {"start": log["initial_verdicts"], "steps": steps}

    data = json.dumps(patients).replace("</", "<\\/")
    page = PAGE.replace("DATA_GOES_HERE", data).replace("SPLIT_GOES_HERE", split)
    page = page.replace("FIRST_PATIENT_GOES_HERE", first_patient)
    if not os.path.exists("runs"):
        os.makedirs("runs")
    file = open("runs/demo.html", "w")
    file.write(page)
    file.close()
    print("wrote runs/demo.html")
    webbrowser.open("file://" + os.path.abspath("runs/demo.html"))


PAGE = """<!doctype html>
<html>
<head>
<meta charset="utf-8">
<title>Trial matching demo</title>
<style>
body { font-family: sans-serif; margin: 20px; color: #222; }
.row { display: flex; gap: 20px; }
.column { flex: 1; border: 1px solid #ccc; border-radius: 6px; padding: 10px; height: 70vh; overflow-y: auto; }
.note { white-space: pre-wrap; font-size: 14px; }
.turn { border-bottom: 1px solid #eee; padding: 6px 0; }
.question { font-weight: bold; }
.reply { color: #555; margin: 4px 0; }
.filled { color: #2a6; font-size: 13px; }
table { border-collapse: collapse; width: 100%; font-size: 14px; }
td, th { border-bottom: 1px solid #eee; padding: 4px; text-align: left; }
.right { color: #2a6; font-weight: bold; }
.asked { color: #888; font-size: 12px; }
.changed { background: #fff3b0; }
.wrong { color: #c33; font-weight: bold; }
button, select { font-size: 15px; margin-right: 6px; }
#score { font-size: 18px; margin: 12px 0; }
</style>
</head>
<body>
<h2>Clinical trial matching: SPLIT_GOES_HERE patients</h2>
<div>
  Patient <select id="patient"></select>
  Agent <select id="agent"></select>
  <button onclick="back()">Back</button>
  <button onclick="next()">Next</button>
  <button onclick="showAll()">Show all</button>
</div>
<div id="score"></div>
<div class="row">
  <div class="column"><h3>Medical note</h3><div id="note" class="note"></div></div>
  <div class="column"><h3>Conversation</h3><div id="conversation"></div></div>
  <div class="column"><h3>Trials</h3><table id="trials"></table></div>
</div>
<script>
var data = DATA_GOES_HERE;
var step = 0;

function current() {
  var patient = data[document.getElementById("patient").value];
  return [patient, patient.agents[document.getElementById("agent").value]];
}

function draw() {
  var both = current();
  var patient = both[0];
  var agent = both[1];
  document.getElementById("note").textContent = patient.note;

  var html = "";
  for (var i = 0; i < step; i++) {
    var s = agent.steps[i];
    html += "<div class='turn'><div class='question'>Q" + (i + 1) + ": " + escape(s.question) + "</div>";
    if (s.asked) { html += "<div class='asked'>asked about: " + escape(s.asked) + "</div>"; }
    html += "<div class='reply'>Patient: " + escape(s.reply) + "</div>";
    for (var j = 0; j < s.filled.length; j++) {
      html += "<div class='filled'>+ " + escape(s.filled[j]) + "</div>";
    }
    html += "</div>";
  }
  if (step == 0) { html = "<i>No questions asked yet. Press Next.</i>"; }
  document.getElementById("conversation").innerHTML = html;

  var verdicts = agent.start;
  if (step > 0) { verdicts = agent.steps[step - 1].verdicts; }
  var before = agent.start;
  if (step > 1) { before = agent.steps[step - 2].verdicts; }
  var right = 0;
  var rows = "<tr><th>Trial</th><th>Agent says</th><th>Truth</th><th></th></tr>";
  for (var i = 0; i < patient.trials.length; i++) {
    var trial = patient.trials[i];
    var says = verdicts[trial.id];
    var truth = trial.eligible ? "eligible" : "ineligible";
    var ok = says == truth;
    if (ok) { right++; }
    var flipped = step > 0 && before[trial.id] != says;
    rows += "<tr" + (flipped ? " class='changed'" : "") + "><td><b>" + trial.id + "</b><br>" + escape(trial.title) + "</td><td>" + says + "</td><td>" + truth +
      "</td><td class='" + (ok ? "right'>&#10003;" : "wrong'>&#10007;") + "</td></tr>";
  }
  document.getElementById("trials").innerHTML = rows;
  document.getElementById("score").textContent = "After " + step + " of " + agent.steps.length + " questions: " +
    right + " of " + patient.trials.length + " trials right";
}

function escape(text) {
  var div = document.createElement("div");
  div.textContent = text;
  return div.innerHTML;
}

function next() { if (step < current()[1].steps.length) { step++; draw(); } }
function back() { if (step > 0) { step--; draw(); } }
function showAll() { step = current()[1].steps.length; draw(); }

function fillAgents() {
  var patient = data[document.getElementById("patient").value];
  var select = document.getElementById("agent");
  var old = select.value;
  select.innerHTML = "";
  for (var name in patient.agents) {
    select.innerHTML += "<option" + (name == old ? " selected" : "") + ">" + name + "</option>";
  }
}

var patientSelect = document.getElementById("patient");
for (var id in data) { patientSelect.innerHTML += "<option>" + id + "</option>"; }
if (data["FIRST_PATIENT_GOES_HERE"]) { patientSelect.value = "FIRST_PATIENT_GOES_HERE"; }
patientSelect.onchange = function () { fillAgents(); step = 0; draw(); };
document.getElementById("agent").onchange = function () { step = 0; draw(); };
fillAgents();
draw();
</script>
</body>
</html>
"""

main()
