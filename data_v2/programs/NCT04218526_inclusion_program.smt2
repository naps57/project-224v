;; ===================== QUALIFIER LINKER =====================
;; Rule: add (qualifier => stem) only when BOTH are Bool; remove (stem => qualifier); drop ill-typed implications.
;; Added_aux=1 Removed_reverse=0 Removed_illtyped=0 Skipped_nonbool_pairs=0
;; =============================================================

;; Declarations/definitions (original + any auto-added Bool stems)
(declare-const patient_has_diagnosis_of_parkinson_disease_now@@confirmed_by_movement_disorder_neurologist_with_other_disorders_excluded Bool)
(declare-const patient_has_finding_of_severe_gait_dysfunction_with_predominant_axial_symptoms_now Bool)
(declare-const patient_mds_updrs_td_pigd_ratio_value_recorded_now Real)
(declare-const patient_freezing_of_gait_questionnaire_score_value_recorded_now Real)
(declare-const patient_age_value_recorded_now_in_years Real)
(declare-const patient_updrs_improvement_with_levodopa_value_recorded_now_withunit_percent Real)
(declare-const patient_has_finding_of_freezing_of_gait_refractory_to_levodopa_above_600_mg_now Bool)
(declare-const patient_has_finding_of_insignificant_tremor_bradykinesia_and_rigidity_now Bool)
(declare-const patient_is_poor_candidate_for_stn_or_gpi_deep_brain_stimulation_now Bool)
(declare-const patient_has_diagnosis_of_parkinson_disease_now Bool)

;; AUTO auxiliary (qualifier => stem) links [Bool→Bool]
(assert (! (=> patient_has_diagnosis_of_parkinson_disease_now@@confirmed_by_movement_disorder_neurologist_with_other_disorders_excluded patient_has_diagnosis_of_parkinson_disease_now) :named AUTO_AUXILIARY_QUAL_IMPLIES_STEM_0))

;; Other kept assertions
(assert (! patient_has_diagnosis_of_parkinson_disease_now@@confirmed_by_movement_disorder_neurologist_with_other_disorders_excluded :named REQ0_COMPONENT0_PRESCREEN_NOTES_MUST_COMPLETELY_SUFFICE))
(assert (! patient_has_finding_of_severe_gait_dysfunction_with_predominant_axial_symptoms_now :named REQ1_COMPONENT0_OTHER_REQUIREMENTS))
(assert (! (<= patient_mds_updrs_td_pigd_ratio_value_recorded_now 0.9) :named REQ1_COMPONENT1_OTHER_REQUIREMENTS))
(assert (! (> patient_freezing_of_gait_questionnaire_score_value_recorded_now 12.0) :named REQ1_COMPONENT2_OTHER_REQUIREMENTS))
(assert (! (and (>= patient_age_value_recorded_now_in_years 40.0) (<= patient_age_value_recorded_now_in_years 75.0)) :named REQ2_COMPONENT0_OTHER_REQUIREMENTS))
(assert (! (> patient_updrs_improvement_with_levodopa_value_recorded_now_withunit_percent 20.0) :named REQ2_COMPONENT1_OTHER_REQUIREMENTS))
(assert (! patient_has_finding_of_freezing_of_gait_refractory_to_levodopa_above_600_mg_now :named REQ3_COMPONENT0_OTHER_REQUIREMENTS))
(assert (! patient_has_finding_of_insignificant_tremor_bradykinesia_and_rigidity_now :named REQ4_COMPONENT0_OTHER_REQUIREMENTS))
(assert (! patient_is_poor_candidate_for_stn_or_gpi_deep_brain_stimulation_now :named REQ4_COMPONENT1_OTHER_REQUIREMENTS))
