;; ===================== QUALIFIER LINKER =====================
;; Rule: add (qualifier => stem) only when BOTH are Bool; remove (stem => qualifier); drop ill-typed implications.
;; Added_aux=0 Removed_reverse=0 Removed_illtyped=0 Skipped_nonbool_pairs=0
;; =============================================================

;; Declarations/definitions (original + any auto-added Bool stems)
(declare-const patient_age_value_recorded_now_in_years Real)
(declare-const patient_body_mass_index_value_recorded_now_withunit_kg_per_m2 Real)
(declare-const patient_has_diagnosis_of_dyslipidemia_now Bool)
(declare-const patient_has_diagnosis_of_hypertensive_disorder_now Bool)
(declare-const patient_has_diagnosis_of_obstructive_sleep_apnea_now Bool)
(declare-const patient_has_finding_of_fatty_liver_now Bool)
(declare-const patient_has_finding_of_prediabetes_now Bool)

;; Other kept assertions
(assert (! (>= patient_age_value_recorded_now_in_years 18.0) :named REQ0_COMPONENT0_OTHER_REQUIREMENTS))
(assert (! (or (>= patient_body_mass_index_value_recorded_now_withunit_kg_per_m2 30.0) (and (>= patient_body_mass_index_value_recorded_now_withunit_kg_per_m2 27.0) (or patient_has_diagnosis_of_dyslipidemia_now patient_has_diagnosis_of_hypertensive_disorder_now patient_has_diagnosis_of_obstructive_sleep_apnea_now patient_has_finding_of_fatty_liver_now patient_has_finding_of_prediabetes_now))) :named REQ0_COMPONENT1_PRESCREEN_NOTES_MUST_COMPLETELY_SUFFICE))
