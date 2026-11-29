;; ===================== QUALIFIER LINKER =====================
;; Rule: add (qualifier => stem) only when BOTH are Bool; remove (stem => qualifier); drop ill-typed implications.
;; Added_aux=0 Removed_reverse=0 Removed_illtyped=0 Skipped_nonbool_pairs=0
;; =============================================================

;; Declarations/definitions (original + any auto-added Bool stems)
(declare-const patient_age_value_recorded_now_in_years Real)
(declare-const patient_has_undergone_nimh_screening_protocol_assessment_inthehistory Bool)
(declare-const patient_has_finding_of_healthy_now Bool)

;; Other kept assertions
(assert (! patient_has_finding_of_healthy_now :named REQ0_COMPONENT0_PRESCREEN_NOTES_MUST_COMPLETELY_SUFFICE))
(assert (! (and (>= patient_age_value_recorded_now_in_years 18.0) (<= patient_age_value_recorded_now_in_years 65.0)) :named REQ1_COMPONENT0_OTHER_REQUIREMENTS))
(assert (! patient_has_undergone_nimh_screening_protocol_assessment_inthehistory :named REQ3_COMPONENT0_OTHER_REQUIREMENTS))
