;; ===================== QUALIFIER LINKER =====================
;; Rule: add (qualifier => stem) only when BOTH are Bool; remove (stem => qualifier); drop ill-typed implications.
;; Added_aux=0 Removed_reverse=0 Removed_illtyped=0 Skipped_nonbool_pairs=0
;; =============================================================

;; Declarations/definitions (original + any auto-added Bool stems)
(declare-const patient_age_value_recorded_now_in_years Real)
(declare-const patient_serum_creatinine_value_recorded_now_withunit_mg_per_dl Real)
(declare-const patient_direct_bilirubin_value_recorded_now_withunit_mg_per_dl Real)
(declare-const patient_has_finding_of_aminotransferase_at_most_3_times_upper_limit_of_normal_now Bool)
(declare-const patient_oxygen_saturation_on_room_air_value_recorded_now_withunit_percent Real)
(declare-const patient_has_diagnosis_of_large_b_cell_lymphoma_now Bool)
(declare-const patient_has_finding_of_chemotherapy_refractory_disease_now Bool)
(declare-const patient_has_finding_of_relapse_within_12_months_of_autologous_transplant_now Bool)
(declare-const patient_has_finding_of_relapse_after_two_or_more_chemoimmunotherapies_now Bool)
(declare-const patient_has_finding_of_radiographically_documented_disease_now Bool)

;; Other kept assertions
(assert (! (>= patient_age_value_recorded_now_in_years 18.0) :named REQ0_COMPONENT0_OTHER_REQUIREMENTS))
(assert (! (<= patient_serum_creatinine_value_recorded_now_withunit_mg_per_dl 2.0) :named REQ1_COMPONENT0_OTHER_REQUIREMENTS))
(assert (! (<= patient_direct_bilirubin_value_recorded_now_withunit_mg_per_dl 2.0) :named REQ1_COMPONENT1_OTHER_REQUIREMENTS))
(assert (! patient_has_finding_of_aminotransferase_at_most_3_times_upper_limit_of_normal_now :named REQ1_COMPONENT2_OTHER_REQUIREMENTS))
(assert (! (>= patient_oxygen_saturation_on_room_air_value_recorded_now_withunit_percent 92.0) :named REQ2_COMPONENT0_OTHER_REQUIREMENTS))
(assert (! patient_has_diagnosis_of_large_b_cell_lymphoma_now :named REQ3_COMPONENT0_PRESCREEN_NOTES_MUST_COMPLETELY_SUFFICE))
(assert (! true :named REQ4_COMPONENT0_OTHER_REQUIREMENTS))
(assert (! true :named REQ5_COMPONENT0_OTHER_REQUIREMENTS))
(assert (! true :named REQ6_COMPONENT0_OTHER_REQUIREMENTS))
(assert (! true :named REQ7_COMPONENT0_OTHER_REQUIREMENTS))
(assert (! (or patient_has_finding_of_chemotherapy_refractory_disease_now patient_has_finding_of_relapse_within_12_months_of_autologous_transplant_now patient_has_finding_of_relapse_after_two_or_more_chemoimmunotherapies_now) :named REQ8_COMPONENT0_OTHER_REQUIREMENTS))
(assert (! true :named REQ9_COMPONENT0_OTHER_REQUIREMENTS))
(assert (! true :named REQ10_COMPONENT0_OTHER_REQUIREMENTS))
(assert (! patient_has_finding_of_radiographically_documented_disease_now :named REQ11_COMPONENT0_OTHER_REQUIREMENTS))
