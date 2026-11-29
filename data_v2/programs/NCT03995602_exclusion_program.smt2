;; ===================== QUALIFIER LINKER =====================
;; Rule: add (qualifier => stem) only when BOTH are Bool; remove (stem => qualifier); drop ill-typed implications.
;; Added_aux=0 Removed_reverse=0 Removed_illtyped=0 Skipped_nonbool_pairs=0
;; =============================================================

;; Declarations/definitions (original + any auto-added Bool stems)
(declare-const patient_has_diagnosis_of_disorder_of_cardiovascular_system_inthehistory Bool)
(declare-const patient_systolic_blood_pressure_value_recorded_now_withunit_mm_hg Real)
(declare-const patient_body_mass_index_value_recorded_now_withunit_kg_per_m2 Real)
(declare-const patient_has_diagnosis_of_diabetes_mellitus_inthehistory Bool)
(declare-const patient_has_diagnosis_of_metabolic_syndrome_inthehistory Bool)
(declare-const patient_has_diagnosis_of_end_stage_renal_disease_inthehistory Bool)
(declare-const patient_has_diagnosis_of_malignant_neoplastic_disease_inthehistory Bool)
(declare-const patient_heart_rate_value_recorded_now_withunit_beats_per_minute Real)
(declare-const patient_has_allergy_to_dragon_fruit_or_cactus_pear_or_significant_food_now Bool)
(declare-const patient_is_taking_cardiovascular_affecting_medication_or_supplement_now Bool)
(declare-const patient_weight_loss_value_recorded_inthepast6months_withunit_percent Real)
(declare-const patient_is_on_diet_now Bool)
(declare-const patient_has_participated_in_another_study_inthepast1months Bool)
(declare-const patient_is_smoker_now Bool)
(declare-const patient_is_pregnant_now Bool)
(declare-const patient_is_planning_pregnancy_inthefuture6months Bool)
(declare-const patient_has_finding_of_condition_posing_unacceptable_risk_per_investigator_now Bool)

;; Other kept assertions
(assert (! (not patient_has_diagnosis_of_disorder_of_cardiovascular_system_inthehistory) :named REQ0_COMPONENT0_OTHER_REQUIREMENTS))
(assert (! (not (>= patient_systolic_blood_pressure_value_recorded_now_withunit_mm_hg 140.0)) :named REQ1_COMPONENT0_OTHER_REQUIREMENTS))
(assert (! (not (>= patient_body_mass_index_value_recorded_now_withunit_kg_per_m2 30.0)) :named REQ2_COMPONENT0_OTHER_REQUIREMENTS))
(assert (! (not (or patient_has_diagnosis_of_diabetes_mellitus_inthehistory patient_has_diagnosis_of_metabolic_syndrome_inthehistory patient_has_diagnosis_of_end_stage_renal_disease_inthehistory patient_has_diagnosis_of_malignant_neoplastic_disease_inthehistory)) :named REQ3_COMPONENT0_OTHER_REQUIREMENTS))
(assert (! (not (or (< patient_heart_rate_value_recorded_now_withunit_beats_per_minute 60.0) (> patient_heart_rate_value_recorded_now_withunit_beats_per_minute 100.0))) :named REQ4_COMPONENT0_OTHER_REQUIREMENTS))
(assert (! (not patient_has_allergy_to_dragon_fruit_or_cactus_pear_or_significant_food_now) :named REQ5_COMPONENT0_OTHER_REQUIREMENTS))
(assert (! (not patient_is_taking_cardiovascular_affecting_medication_or_supplement_now) :named REQ6_COMPONENT0_OTHER_REQUIREMENTS))
(assert (! (not (or (> patient_weight_loss_value_recorded_inthepast6months_withunit_percent 10.0) patient_is_on_diet_now)) :named REQ7_COMPONENT0_OTHER_REQUIREMENTS))
(assert (! (not patient_has_participated_in_another_study_inthepast1months) :named REQ8_COMPONENT0_OTHER_REQUIREMENTS))
(assert (! (not patient_is_smoker_now) :named REQ9_COMPONENT0_OTHER_REQUIREMENTS))
(assert (! (not patient_is_pregnant_now) :named REQ10_COMPONENT0_OTHER_REQUIREMENTS))
(assert (! (not patient_is_planning_pregnancy_inthefuture6months) :named REQ10_COMPONENT1_CAN_ALWAYS_GO_FROM_SATISFIED_TO_NOTSATISFIED))
(assert (! (not patient_has_finding_of_condition_posing_unacceptable_risk_per_investigator_now) :named REQ11_COMPONENT0_CAN_ALWAYS_GO_FROM_SATISFIED_TO_NOTSATISFIED))
