;; ===================== QUALIFIER LINKER =====================
;; Rule: add (qualifier => stem) only when BOTH are Bool; remove (stem => qualifier); drop ill-typed implications.
;; Added_aux=2 Removed_reverse=0 Removed_illtyped=0 Skipped_nonbool_pairs=0
;; =============================================================

;; Declarations/definitions (original + any auto-added Bool stems)
(declare-const patient_age_value_recorded_now_in_years Real)
(declare-const patient_is_pregnant_now Bool)
(declare-const patient_is_breastfeeding_now Bool)
(declare-const patient_has_finding_of_low_density_lipoprotein_cholesterol_above_ncep_goal_now Bool)
(declare-const patient_has_finding_of_coronary_heart_disease_or_equivalent_risk_category_now Bool)
(declare-const patient_low_density_lipoprotein_cholesterol_value_recorded_now_withunit_mg_per_dl Real)
(declare-const patient_triglyceride_value_recorded_now_withunit_mg_per_dl Real)
(declare-const patient_has_finding_of_thyroid_function_tests_normal_now Bool)
(declare-const patient_hemoglobin_a1c_value_recorded_now_withunit_percent Real)
(declare-const patient_has_diagnosis_of_diabetes_mellitus_now Bool)
(declare-const patient_is_on_stable_oral_hypoglycemic_or_insulin_regimen_now Bool)
(declare-const patient_is_taking_lipid_modifying_agent_now@@stable_including_statin_for_at_least_2_weeks Bool)
(declare-const patient_is_taking_statin_now@@at_least_half_maximal_dose Bool)
(declare-const patient_has_finding_of_intolerance_to_statin_now Bool)
(declare-const patient_is_taking_lipid_modifying_agent_now Bool)
(declare-const patient_is_taking_statin_now Bool)

;; AUTO auxiliary (qualifier => stem) links [Bool→Bool]
(assert (! (=> patient_is_taking_lipid_modifying_agent_now@@stable_including_statin_for_at_least_2_weeks patient_is_taking_lipid_modifying_agent_now) :named AUTO_AUXILIARY_QUAL_IMPLIES_STEM_0))
(assert (! (=> patient_is_taking_statin_now@@at_least_half_maximal_dose patient_is_taking_statin_now) :named AUTO_AUXILIARY_QUAL_IMPLIES_STEM_1))

;; Other kept assertions
(assert (! true :named REQ0_COMPONENT0_OTHER_REQUIREMENTS))
(assert (! (>= patient_age_value_recorded_now_in_years 18.0) :named REQ1_COMPONENT0_OTHER_REQUIREMENTS))
(assert (! (not patient_is_pregnant_now) :named REQ2_COMPONENT0_OTHER_REQUIREMENTS))
(assert (! (not patient_is_breastfeeding_now) :named REQ2_COMPONENT1_OTHER_REQUIREMENTS))
(assert (! patient_has_finding_of_low_density_lipoprotein_cholesterol_above_ncep_goal_now :named REQ3_COMPONENT0_PRESCREEN_NOTES_MUST_COMPLETELY_SUFFICE))
(assert (! patient_has_finding_of_coronary_heart_disease_or_equivalent_risk_category_now :named REQ4_COMPONENT0_OTHER_REQUIREMENTS))
(assert (! (and (>= patient_low_density_lipoprotein_cholesterol_value_recorded_now_withunit_mg_per_dl 100.0) (<= patient_low_density_lipoprotein_cholesterol_value_recorded_now_withunit_mg_per_dl 160.0)) :named REQ5_COMPONENT0_OTHER_REQUIREMENTS))
(assert (! (and (>= patient_triglyceride_value_recorded_now_withunit_mg_per_dl 100.0) (<= patient_triglyceride_value_recorded_now_withunit_mg_per_dl 500.0)) :named REQ5_COMPONENT1_OTHER_REQUIREMENTS))
(assert (! patient_has_finding_of_thyroid_function_tests_normal_now :named REQ6_COMPONENT0_OTHER_REQUIREMENTS))
(assert (! (< patient_hemoglobin_a1c_value_recorded_now_withunit_percent 8.5) :named REQ7_COMPONENT0_OTHER_REQUIREMENTS))
(assert (! (=> patient_has_diagnosis_of_diabetes_mellitus_now patient_is_on_stable_oral_hypoglycemic_or_insulin_regimen_now) :named REQ7_COMPONENT1_OTHER_REQUIREMENTS))
(assert (! patient_is_taking_lipid_modifying_agent_now@@stable_including_statin_for_at_least_2_weeks :named REQ8_COMPONENT0_OTHER_REQUIREMENTS))
(assert (! (or patient_is_taking_statin_now@@at_least_half_maximal_dose patient_has_finding_of_intolerance_to_statin_now) :named REQ8_COMPONENT1_OTHER_REQUIREMENTS))
