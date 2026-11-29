;; ===================== QUALIFIER LINKER =====================
;; Rule: add (qualifier => stem) only when BOTH are Bool; remove (stem => qualifier); drop ill-typed implications.
;; Added_aux=0 Removed_reverse=0 Removed_illtyped=0 Skipped_nonbool_pairs=0
;; =============================================================

;; Declarations/definitions (original + any auto-added Bool stems)
(declare-const patient_age_value_recorded_now_in_years Real)
(declare-const patient_has_undergone_nimh_screening_protocol_assessment_inthehistory Bool)
(declare-const patient_has_diagnosis_of_major_depressive_disorder_now Bool)
(declare-const patient_has_finding_of_major_depressive_episode_now Bool)
(declare-const patient_major_depressive_episode_duration_value_recorded_now_withunit_weeks Real)
(declare-const patient_madrs_score_value_recorded_now Real)
(declare-const patient_young_mania_rating_scale_score_value_recorded_now Real)
(declare-const patient_number_of_failed_adequate_antidepressant_trials_value_recorded_now Int)

;; Existing auxiliary assertions
(assert (! (=> patient_has_finding_of_major_depressive_episode_now patient_has_diagnosis_of_major_depressive_disorder_now) :named REQ6_AUXILIARY0))

;; Other kept assertions
(assert (! true :named REQ0_COMPONENT0_OTHER_REQUIREMENTS))
(assert (! (and (>= patient_age_value_recorded_now_in_years 18.0) (<= patient_age_value_recorded_now_in_years 65.0)) :named REQ1_COMPONENT0_OTHER_REQUIREMENTS))
(assert (! patient_has_undergone_nimh_screening_protocol_assessment_inthehistory :named REQ3_COMPONENT0_OTHER_REQUIREMENTS))
(assert (! true :named REQ5_COMPONENT0_OTHER_REQUIREMENTS))
(assert (! patient_has_diagnosis_of_major_depressive_disorder_now :named REQ6_COMPONENT0_PRESCREEN_NOTES_MUST_COMPLETELY_SUFFICE))
(assert (! patient_has_finding_of_major_depressive_episode_now :named REQ6_COMPONENT1_PRESCREEN_NOTES_MUST_COMPLETELY_SUFFICE))
(assert (! (>= patient_major_depressive_episode_duration_value_recorded_now_withunit_weeks 2.0) :named REQ6_COMPONENT2_OTHER_REQUIREMENTS))
(assert (! (>= patient_madrs_score_value_recorded_now 20.0) :named REQ7_COMPONENT0_OTHER_REQUIREMENTS))
(assert (! (< patient_young_mania_rating_scale_score_value_recorded_now 12.0) :named REQ7_COMPONENT1_OTHER_REQUIREMENTS))
(assert (! (>= patient_number_of_failed_adequate_antidepressant_trials_value_recorded_now 1) :named REQ8_COMPONENT0_OTHER_REQUIREMENTS))
