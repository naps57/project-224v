;; ===================== QUALIFIER LINKER =====================
;; Rule: add (qualifier => stem) only when BOTH are Bool; remove (stem => qualifier); drop ill-typed implications.
;; Added_aux=0 Removed_reverse=0 Removed_illtyped=0 Skipped_nonbool_pairs=0
;; =============================================================

;; Declarations/definitions (original + any auto-added Bool stems)
(declare-const patient_has_diagnosis_of_recurrent_major_depression_moderate_episode_now Bool)
(declare-const patient_hamd17_total_score_decrease_after_12_weeks_value_recorded_now_withunit_percent Real)

;; Other kept assertions
(assert (! true :named REQ0_COMPONENT0_OTHER_REQUIREMENTS))
(assert (! patient_has_diagnosis_of_recurrent_major_depression_moderate_episode_now :named REQ1_COMPONENT0_PRESCREEN_NOTES_MUST_COMPLETELY_SUFFICE))
(assert (! (>= patient_hamd17_total_score_decrease_after_12_weeks_value_recorded_now_withunit_percent 50.0) :named REQ1_COMPONENT1_OTHER_REQUIREMENTS))
