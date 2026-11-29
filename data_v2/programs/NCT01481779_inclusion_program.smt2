;; ===================== QUALIFIER LINKER =====================
;; Rule: add (qualifier => stem) only when BOTH are Bool; remove (stem => qualifier); drop ill-typed implications.
;; Added_aux=0 Removed_reverse=0 Removed_illtyped=0 Skipped_nonbool_pairs=0
;; =============================================================

;; Declarations/definitions (original + any auto-added Bool stems)
(declare-const patient_has_diagnosis_of_diabetes_mellitus_now Bool)
(declare-const patient_diabetes_duration_value_recorded_now_withunit_years Real)
(declare-const patient_hemoglobin_a1c_value_recorded_now_withunit_percent Real)
(declare-const patient_body_mass_index_value_recorded_now_withunit_kg_per_m2 Real)
(declare-const patient_is_undergoing_basal_insulin_with_premeal_insulin_inthepast90days Bool)
(declare-const patient_is_undergoing_mixed_insulin_regimen_at_least_twice_daily_inthepast90days Bool)
(declare-const patient_is_undergoing_continuous_subcutaneous_insulin_infusion_inthepast90days Bool)
(declare-const patient_sex_is_female_now Bool)
(declare-const patient_is_breastfeeding_now Bool)
(declare-const patient_has_positive_pregnancy_test_now Bool)

;; Other kept assertions
(assert (! patient_has_diagnosis_of_diabetes_mellitus_now :named REQ0_COMPONENT0_PRESCREEN_NOTES_MUST_COMPLETELY_SUFFICE))
(assert (! (>= patient_diabetes_duration_value_recorded_now_withunit_years 1.0) :named REQ0_COMPONENT1_OTHER_REQUIREMENTS))
(assert (! (< patient_hemoglobin_a1c_value_recorded_now_withunit_percent 12.0) :named REQ1_COMPONENT0_OTHER_REQUIREMENTS))
(assert (! (<= patient_body_mass_index_value_recorded_now_withunit_kg_per_m2 35.0) :named REQ2_COMPONENT0_OTHER_REQUIREMENTS))
(assert (! (or patient_is_undergoing_basal_insulin_with_premeal_insulin_inthepast90days patient_is_undergoing_mixed_insulin_regimen_at_least_twice_daily_inthepast90days patient_is_undergoing_continuous_subcutaneous_insulin_infusion_inthepast90days) :named REQ3_COMPONENT0_OTHER_REQUIREMENTS))
(assert (! true :named REQ4_COMPONENT0_OTHER_REQUIREMENTS))
(assert (! true :named REQ5_COMPONENT0_OTHER_REQUIREMENTS))
(assert (! true :named REQ6_COMPONENT0_OTHER_REQUIREMENTS))
(assert (! true :named REQ7_COMPONENT0_OTHER_REQUIREMENTS))
(assert (! true :named REQ8_COMPONENT0_OTHER_REQUIREMENTS))
(assert (! (=> patient_sex_is_female_now (not patient_is_breastfeeding_now)) :named REQ9_COMPONENT0_OTHER_REQUIREMENTS))
(assert (! (=> patient_sex_is_female_now (not patient_has_positive_pregnancy_test_now)) :named REQ10_COMPONENT0_OTHER_REQUIREMENTS))
