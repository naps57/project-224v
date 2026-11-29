;; ===================== QUALIFIER LINKER =====================
;; Rule: add (qualifier => stem) only when BOTH are Bool; remove (stem => qualifier); drop ill-typed implications.
;; Added_aux=1 Removed_reverse=0 Removed_illtyped=0 Skipped_nonbool_pairs=0
;; =============================================================

;; Declarations/definitions (original + any auto-added Bool stems)
(declare-const patient_age_value_recorded_now_in_years Real)
(declare-const patient_has_finding_of_major_depressive_episode_now Bool)
(declare-const patient_is_undergoing_antidepressant_therapy_now Bool)
(declare-const patient_hamilton_depression_rating_scale_17_score_value_recorded_now Real)
(declare-const patient_is_undergoing_antidepressant_therapy_now@@stable_for_6_weeks Bool)
(declare-const patient_is_smoker_now Bool)

;; AUTO auxiliary (qualifier => stem) links [Bool→Bool]
(assert (! (=> patient_is_undergoing_antidepressant_therapy_now@@stable_for_6_weeks patient_is_undergoing_antidepressant_therapy_now) :named AUTO_AUXILIARY_QUAL_IMPLIES_STEM_0))

;; Other kept assertions
(assert (! (and (>= patient_age_value_recorded_now_in_years 18.0) (<= patient_age_value_recorded_now_in_years 55.0)) :named REQ0_COMPONENT0_OTHER_REQUIREMENTS))
(assert (! patient_has_finding_of_major_depressive_episode_now :named REQ1_COMPONENT0_PRESCREEN_NOTES_MUST_COMPLETELY_SUFFICE))
(assert (! patient_is_undergoing_antidepressant_therapy_now :named REQ1_COMPONENT1_PRESCREEN_NOTES_MUST_COMPLETELY_SUFFICE))
(assert (! (> patient_hamilton_depression_rating_scale_17_score_value_recorded_now 13.0) :named REQ1_COMPONENT2_OTHER_REQUIREMENTS))
(assert (! patient_is_undergoing_antidepressant_therapy_now@@stable_for_6_weeks :named REQ2_COMPONENT0_OTHER_REQUIREMENTS))
(assert (! (not patient_is_smoker_now) :named REQ3_COMPONENT0_OTHER_REQUIREMENTS))
