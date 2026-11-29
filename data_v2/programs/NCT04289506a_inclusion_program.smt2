;; ===================== QUALIFIER LINKER =====================
;; Rule: add (qualifier => stem) only when BOTH are Bool; remove (stem => qualifier); drop ill-typed implications.
;; Added_aux=0 Removed_reverse=0 Removed_illtyped=0 Skipped_nonbool_pairs=0
;; =============================================================

;; Declarations/definitions (original + any auto-added Bool stems)
(declare-const patient_age_value_recorded_now_in_years Real)
(declare-const patient_was_admitted_within_72_hours_of_sepsis_symptom_onset_now Bool)
(declare-const patient_has_diagnosis_of_sepsis_now Bool)
(declare-const patient_has_finding_of_defined_focus_of_infection_now Bool)
(declare-const patient_sofa_score_value_recorded_now Real)
(declare-const patient_has_finding_of_organ_specific_sofa_subscore_of_2_now Bool)

;; Existing auxiliary assertions
(assert (! (= patient_has_diagnosis_of_sepsis_now (and patient_has_finding_of_defined_focus_of_infection_now (> patient_sofa_score_value_recorded_now 2.0) patient_has_finding_of_organ_specific_sofa_subscore_of_2_now)) :named REQ3_AUXILIARY0))

;; Other kept assertions
(assert (! true :named REQ0_COMPONENT0_OTHER_REQUIREMENTS))
(assert (! (>= patient_age_value_recorded_now_in_years 18.0) :named REQ1_COMPONENT0_OTHER_REQUIREMENTS))
(assert (! patient_was_admitted_within_72_hours_of_sepsis_symptom_onset_now :named REQ2_COMPONENT0_OTHER_REQUIREMENTS))
(assert (! patient_has_diagnosis_of_sepsis_now :named REQ3_COMPONENT0_PRESCREEN_NOTES_MUST_COMPLETELY_SUFFICE))
(assert (! true :named REQ4_COMPONENT0_OTHER_REQUIREMENTS))
(assert (! true :named REQ5_COMPONENT0_OTHER_REQUIREMENTS))
(assert (! true :named REQ6_COMPONENT0_OTHER_REQUIREMENTS))
(assert (! true :named REQ7_COMPONENT0_OTHER_REQUIREMENTS))
