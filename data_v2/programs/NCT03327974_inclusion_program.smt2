;; ===================== QUALIFIER LINKER =====================
;; Rule: add (qualifier => stem) only when BOTH are Bool; remove (stem => qualifier); drop ill-typed implications.
;; Added_aux=0 Removed_reverse=0 Removed_illtyped=0 Skipped_nonbool_pairs=0
;; =============================================================

;; Declarations/definitions (original + any auto-added Bool stems)
(declare-const patient_age_value_recorded_now_in_years Real)
(declare-const patient_has_finding_of_major_depressive_episode_now Bool)
(declare-const patient_madrs_score_value_recorded_now Real)
(declare-const patient_is_starting_or_switching_antidepressant_monotherapy_now Bool)
(declare-const patient_is_able_to_understand_study_now Bool)
(declare-const patient_speaks_french_now Bool)
(declare-const patient_is_able_to_understand_and_conduct_clinical_assessments_now Bool)

;; Other kept assertions
(assert (! (and (>= patient_age_value_recorded_now_in_years 18.0) (<= patient_age_value_recorded_now_in_years 65.0)) :named REQ0_COMPONENT0_OTHER_REQUIREMENTS))
(assert (! patient_has_finding_of_major_depressive_episode_now :named REQ1_COMPONENT0_PRESCREEN_NOTES_MUST_COMPLETELY_SUFFICE))
(assert (! (> patient_madrs_score_value_recorded_now 20.0) :named REQ2_COMPONENT0_OTHER_REQUIREMENTS))
(assert (! patient_is_starting_or_switching_antidepressant_monotherapy_now :named REQ3_COMPONENT0_OTHER_REQUIREMENTS))
(assert (! patient_is_able_to_understand_study_now :named REQ5_COMPONENT0_OTHER_REQUIREMENTS))
(assert (! patient_speaks_french_now :named REQ6_COMPONENT0_OTHER_REQUIREMENTS))
(assert (! patient_is_able_to_understand_and_conduct_clinical_assessments_now :named REQ7_COMPONENT0_OTHER_REQUIREMENTS))
