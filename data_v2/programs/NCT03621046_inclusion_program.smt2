;; ===================== QUALIFIER LINKER =====================
;; Rule: add (qualifier => stem) only when BOTH are Bool; remove (stem => qualifier); drop ill-typed implications.
;; Added_aux=0 Removed_reverse=0 Removed_illtyped=0 Skipped_nonbool_pairs=0
;; =============================================================

;; Declarations/definitions (original + any auto-added Bool stems)
(declare-const patient_has_diagnosis_of_parkinson_disease_now Bool)
(declare-const patient_hoehn_and_yahr_stage_value_recorded_now Real)
(declare-const patient_age_value_recorded_now_in_years Real)

;; Other kept assertions
(assert (! patient_has_diagnosis_of_parkinson_disease_now :named REQ0_COMPONENT0_PRESCREEN_NOTES_MUST_COMPLETELY_SUFFICE))
(assert (! (>= patient_hoehn_and_yahr_stage_value_recorded_now 2.5) :named REQ0_COMPONENT1_OTHER_REQUIREMENTS))
(assert (! (and (>= patient_age_value_recorded_now_in_years 40.0) (<= patient_age_value_recorded_now_in_years 80.0)) :named REQ0_COMPONENT3_OTHER_REQUIREMENTS))
