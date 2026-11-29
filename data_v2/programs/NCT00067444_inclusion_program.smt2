;; ===================== QUALIFIER LINKER =====================
;; Rule: add (qualifier => stem) only when BOTH are Bool; remove (stem => qualifier); drop ill-typed implications.
;; Added_aux=0 Removed_reverse=0 Removed_illtyped=0 Skipped_nonbool_pairs=0
;; =============================================================

;; Declarations/definitions (original + any auto-added Bool stems)
(declare-const patient_has_diagnosis_of_major_depressive_disorder_now Bool)
(declare-const patient_has_finding_of_major_depressive_episode_now Bool)
(declare-const patient_major_depressive_episode_duration_value_recorded_now_withunit_months Real)
(declare-const patient_age_value_recorded_now_in_years Real)

;; Existing auxiliary assertions
(assert (! (=> patient_has_finding_of_major_depressive_episode_now patient_has_diagnosis_of_major_depressive_disorder_now) :named REQ1_AUXILIARY0))

;; Other kept assertions
(assert (! patient_has_diagnosis_of_major_depressive_disorder_now :named REQ0_COMPONENT0_PRESCREEN_NOTES_MUST_COMPLETELY_SUFFICE))
(assert (! patient_has_finding_of_major_depressive_episode_now :named REQ1_COMPONENT0_PRESCREEN_NOTES_MUST_COMPLETELY_SUFFICE))
(assert (! (>= patient_major_depressive_episode_duration_value_recorded_now_withunit_months 2.0) :named REQ1_COMPONENT1_OTHER_REQUIREMENTS))
(assert (! (>= patient_age_value_recorded_now_in_years 60.0) :named REQ2_COMPONENT0_OTHER_REQUIREMENTS))
