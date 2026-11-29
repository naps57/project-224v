;; ===================== QUALIFIER LINKER =====================
;; Rule: add (qualifier => stem) only when BOTH are Bool; remove (stem => qualifier); drop ill-typed implications.
;; Added_aux=0 Removed_reverse=0 Removed_illtyped=0 Skipped_nonbool_pairs=0
;; =============================================================

;; Declarations/definitions (original + any auto-added Bool stems)
(declare-const patient_age_value_recorded_now_in_years Real)
(declare-const patient_respiratory_rate_value_recorded_now_withunit_per_minute Real)
(declare-const patient_has_finding_of_paradoxical_abdominal_motion_now Bool)
(declare-const patient_has_finding_of_intercostal_retraction_now Bool)
(declare-const patient_arterial_paco2_value_recorded_now_withunit_mm_hg Real)

;; Other kept assertions
(assert (! (>= patient_age_value_recorded_now_in_years 18.0) :named REQ0_COMPONENT0_OTHER_REQUIREMENTS))
(assert (! (or (>= patient_respiratory_rate_value_recorded_now_withunit_per_minute 25.0) patient_has_finding_of_paradoxical_abdominal_motion_now patient_has_finding_of_intercostal_retraction_now) :named REQ0_COMPONENT1_OTHER_REQUIREMENTS))
(assert (! true :named REQ1_COMPONENT0_OTHER_REQUIREMENTS))
(assert (! true :named REQ2_COMPONENT0_OTHER_REQUIREMENTS))
(assert (! true :named REQ3_COMPONENT0_OTHER_REQUIREMENTS))
(assert (! (> patient_arterial_paco2_value_recorded_now_withunit_mm_hg 45.0) :named REQ4_COMPONENT0_PRESCREEN_NOTES_MUST_COMPLETELY_SUFFICE))
