;; ===================== QUALIFIER LINKER =====================
;; Rule: add (qualifier => stem) only when BOTH are Bool; remove (stem => qualifier); drop ill-typed implications.
;; Added_aux=1 Removed_reverse=0 Removed_illtyped=0 Skipped_nonbool_pairs=0
;; =============================================================

;; Declarations/definitions (original + any auto-added Bool stems)
(declare-const patient_age_value_recorded_now_in_years Real)
(declare-const patient_sex_is_female_now Bool)
(declare-const patient_is_pregnant_now Bool)
(declare-const patient_is_breastfeeding_now Bool)
(declare-const patient_has_finding_of_major_depressive_episode_now@@non_psychotic Bool)
(declare-const patient_number_of_predictors_of_response_to_neuroleptics_value_recorded_now Int)
(declare-const patient_has_family_history_of_bipolar_disorder_now Bool)
(declare-const patient_has_finding_of_antidepressant_induced_mania_inthehistory Bool)
(declare-const patient_has_finding_of_highly_recurrent_depressive_episodes_inthehistory Bool)
(declare-const patient_has_diagnosis_of_atypical_depression_now Bool)
(declare-const patient_has_finding_of_early_onset_depression_before_age_20_inthehistory Bool)
(declare-const patient_has_finding_of_failure_to_respond_to_antidepressants_inthehistory Bool)
(declare-const patient_has_finding_of_antidepressant_tolerance_inthehistory Bool)
(declare-const patient_has_finding_of_major_depressive_episode_now Bool)

;; Existing auxiliary assertions
(assert (! (= patient_number_of_predictors_of_response_to_neuroleptics_value_recorded_now (+ (ite patient_has_family_history_of_bipolar_disorder_now 1 0) (ite patient_has_finding_of_antidepressant_induced_mania_inthehistory 1 0) (ite patient_has_finding_of_highly_recurrent_depressive_episodes_inthehistory 1 0) (ite patient_has_diagnosis_of_atypical_depression_now 1 0) (ite patient_has_finding_of_early_onset_depression_before_age_20_inthehistory 1 0) (ite patient_has_finding_of_failure_to_respond_to_antidepressants_inthehistory 1 0) (ite patient_has_finding_of_antidepressant_tolerance_inthehistory 1 0))) :named REQ4_AUXILIARY0))

;; AUTO auxiliary (qualifier => stem) links [Bool→Bool]
(assert (! (=> patient_has_finding_of_major_depressive_episode_now@@non_psychotic patient_has_finding_of_major_depressive_episode_now) :named AUTO_AUXILIARY_QUAL_IMPLIES_STEM_0))

;; Other kept assertions
(assert (! (and (>= patient_age_value_recorded_now_in_years 18.0) (<= patient_age_value_recorded_now_in_years 70.0)) :named REQ0_COMPONENT0_OTHER_REQUIREMENTS))
(assert (! (=> patient_sex_is_female_now (and (not patient_is_pregnant_now) (not patient_is_breastfeeding_now))) :named REQ1_COMPONENT0_OTHER_REQUIREMENTS))
(assert (! patient_has_finding_of_major_depressive_episode_now@@non_psychotic :named REQ3_COMPONENT0_PRESCREEN_NOTES_MUST_COMPLETELY_SUFFICE))
(assert (! (>= patient_number_of_predictors_of_response_to_neuroleptics_value_recorded_now 3) :named REQ4_COMPONENT0_OTHER_REQUIREMENTS))
