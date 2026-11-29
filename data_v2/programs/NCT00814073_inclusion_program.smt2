;; ===================== QUALIFIER LINKER =====================
;; Rule: add (qualifier => stem) only when BOTH are Bool; remove (stem => qualifier); drop ill-typed implications.
;; Added_aux=1 Removed_reverse=0 Removed_illtyped=0 Skipped_nonbool_pairs=0
;; =============================================================

;; Declarations/definitions (original + any auto-added Bool stems)
(declare-const patient_has_diagnosis_of_systemic_mastocytosis_now Bool)
(declare-const patient_has_diagnosis_of_smoldering_systemic_mastocytosis_now Bool)
(declare-const patient_has_diagnosis_of_indolent_systemic_mastocytosis_now@@severe Bool)
(declare-const patient_has_diagnosis_of_indolent_systemic_mastocytosis_now Bool)
(declare-const patient_has_finding_of_mast_cell_infiltrates_in_skin_or_bone_marrow_biopsy_now Bool)
(declare-const patient_has_finding_of_treatment_failure_of_mastocytosis_handicap_on_optimized_symptomatic_therapy_now Bool)
(declare-const patient_number_of_mastocytosis_handicaps_value_recorded_now Int)
(declare-const patient_pruritus_score_value_recorded_now Real)
(declare-const patient_number_of_flushes_per_week_value_recorded_now Real)
(declare-const patient_hamilton_depression_rating_scale_17_score_value_recorded_now Real)
(declare-const patient_number_of_stools_per_day_value_recorded_now Real)
(declare-const patient_number_of_mictions_per_day_value_recorded_now Real)
(declare-const patient_fatigue_impact_scale_total_score_value_recorded_now Real)
(declare-const patient_overall_physician_assessment_of_handicap_value_recorded_now Real)
(declare-const patient_ecog_performance_status_value_recorded_now Real)
(declare-const patient_has_finding_of_adequate_organ_function_now Bool)

;; Existing auxiliary assertions
(assert (! (=> patient_has_diagnosis_of_smoldering_systemic_mastocytosis_now patient_has_diagnosis_of_systemic_mastocytosis_now) :named REQ0_AUXILIARY0))
(assert (! (=> patient_has_diagnosis_of_indolent_systemic_mastocytosis_now patient_has_diagnosis_of_systemic_mastocytosis_now) :named REQ0_AUXILIARY1))
(assert (! (= patient_number_of_mastocytosis_handicaps_value_recorded_now (+ (ite (>= patient_pruritus_score_value_recorded_now 9.0) 1 0) (ite (>= patient_number_of_flushes_per_week_value_recorded_now 8.0) 1 0) (ite (>= patient_hamilton_depression_rating_scale_17_score_value_recorded_now 19.0) 1 0) (ite (>= patient_number_of_stools_per_day_value_recorded_now 4.0) 1 0) (ite (>= patient_number_of_mictions_per_day_value_recorded_now 8.0) 1 0) (ite (>= patient_fatigue_impact_scale_total_score_value_recorded_now 75.0) 1 0))) :named REQ3_AUXILIARY0))

;; AUTO auxiliary (qualifier => stem) links [Bool→Bool]
(assert (! (=> patient_has_diagnosis_of_indolent_systemic_mastocytosis_now@@severe patient_has_diagnosis_of_indolent_systemic_mastocytosis_now) :named AUTO_AUXILIARY_QUAL_IMPLIES_STEM_0))

;; Other kept assertions
(assert (! (or patient_has_diagnosis_of_smoldering_systemic_mastocytosis_now patient_has_diagnosis_of_indolent_systemic_mastocytosis_now@@severe) :named REQ0_COMPONENT0_PRESCREEN_NOTES_MUST_COMPLETELY_SUFFICE))
(assert (! patient_has_finding_of_mast_cell_infiltrates_in_skin_or_bone_marrow_biopsy_now :named REQ1_COMPONENT0_OTHER_REQUIREMENTS))
(assert (! patient_has_finding_of_treatment_failure_of_mastocytosis_handicap_on_optimized_symptomatic_therapy_now :named REQ2_COMPONENT0_OTHER_REQUIREMENTS))
(assert (! (>= patient_number_of_mastocytosis_handicaps_value_recorded_now 2) :named REQ3_COMPONENT0_OTHER_REQUIREMENTS))
(assert (! (or (>= patient_pruritus_score_value_recorded_now 9.0) (>= patient_number_of_flushes_per_week_value_recorded_now 8.0) (>= patient_hamilton_depression_rating_scale_17_score_value_recorded_now 19.0) (>= patient_fatigue_impact_scale_total_score_value_recorded_now 75.0)) :named REQ3_COMPONENT1_OTHER_REQUIREMENTS))
(assert (! (>= patient_overall_physician_assessment_of_handicap_value_recorded_now 2.0) :named REQ4_COMPONENT0_OTHER_REQUIREMENTS))
(assert (! (<= patient_ecog_performance_status_value_recorded_now 2.0) :named REQ5_COMPONENT0_OTHER_REQUIREMENTS))
(assert (! patient_has_finding_of_adequate_organ_function_now :named REQ6_COMPONENT0_OTHER_REQUIREMENTS))
