import sys
import time

sys.path.insert(0, "src")

import run
from smt_trial_matching import llm
from smt_trial_matching.llm import patients

#Gemini 3.8 Flash price in dollars per token
INPUT_PRICE = 0.75 / 1000000
OUTPUT_PRICE = 3.75 / 1000000

agents = ["llm_only", "llm_only_intake", "llm_only_intake_fullBudget", "ours", "greedy_smt"]
patient_list = patients("dev")[:10]

for agent in agents:
    #each agent gets its own empty cache so every Gemini call is real and gets counted
    llm.CACHE = "cache/costs_" + agent
    total_cost = 0
    total_seconds = 0
    for patient, trials in patient_list:
        llm.INPUT_TOKENS = 0
        llm.OUTPUT_TOKENS = 0
        start = time.time()
        run.interview(patient, trials, agent, "llm", 10)
        total_seconds = total_seconds + time.time() - start
        total_cost = total_cost + llm.INPUT_TOKENS * INPUT_PRICE + llm.OUTPUT_TOKENS * OUTPUT_PRICE
    print(agent, "$" + str(round(total_cost / len(patient_list), 3)), "per interview,",
          round(total_seconds / len(patient_list)), "seconds per interview")
