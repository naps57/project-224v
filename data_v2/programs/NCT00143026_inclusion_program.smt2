;; ===================== QUALIFIER LINKER =====================
;; Rule: add (qualifier => stem) only when BOTH are Bool; remove (stem => qualifier); drop ill-typed implications.
;; Added_aux=0 Removed_reverse=0 Removed_illtyped=0 Skipped_nonbool_pairs=0
;; =============================================================

;; Declarations/definitions (original + any auto-added Bool stems)
(declare-const patient_has_diagnosis_of_parkinson_disease_now Bool)
(declare-const patient_number_of_cardinal_parkinsonian_symptoms_value_recorded_now Int)
(declare-const patient_has_finding_of_motor_function_non_disabling_per_patient_now Bool)

;; Other kept assertions
(assert (! patient_has_diagnosis_of_parkinson_disease_now :named REQ0_COMPONENT0_PRESCREEN_NOTES_MUST_COMPLETELY_SUFFICE))
(assert (! (>= patient_number_of_cardinal_parkinsonian_symptoms_value_recorded_now 2) :named REQ0_COMPONENT1_OTHER_REQUIREMENTS))
(assert (! patient_has_finding_of_motor_function_non_disabling_per_patient_now :named REQ1_COMPONENT0_OTHER_REQUIREMENTS))
