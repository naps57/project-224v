;; ===================== QUALIFIER LINKER =====================
;; Rule: add (qualifier => stem) only when BOTH are Bool; remove (stem => qualifier); drop ill-typed implications.
;; Added_aux=0 Removed_reverse=0 Removed_illtyped=0 Skipped_nonbool_pairs=0
;; =============================================================

;; Declarations/definitions (original + any auto-added Bool stems)
(declare-const patient_has_finding_of_aminotransferase_above_3_times_upper_limit_of_normal_not_due_to_mast_cell_infiltration_now Bool)
(declare-const patient_has_finding_of_bilirubin_above_protocol_limit_now Bool)
(declare-const patient_has_finding_of_renal_impairment_egfr_below_30_or_creatinine_above_1_5_uln_now Bool)
(declare-const patient_platelet_count_value_recorded_now_withunit_per_microliter Real)
(declare-const patient_has_diagnosis_of_cerebrovascular_accident_or_transient_ischemic_attack_inthepast1years Bool)
(declare-const patient_has_finding_of_risk_of_intracranial_bleeding_now Bool)
(declare-const patient_has_finding_of_primary_brain_malignancy_or_brain_metastases_now Bool)
(declare-const patient_has_finding_of_uncontrolled_cardiovascular_disease_now Bool)
(declare-const patient_is_pregnant_now Bool)
(declare-const patient_is_breastfeeding_now Bool)
(declare-const patient_has_undergone_major_surgery_inthepast14days Bool)
(declare-const patient_has_hypersensitivity_to_avapritinib_now Bool)
(declare-const patient_is_receiving_investigational_agent_now Bool)
(declare-const patient_has_diagnosis_of_other_myeloproliferative_neoplasm_now Bool)

;; Other kept assertions
(assert (! true :named REQ0_COMPONENT0_OTHER_REQUIREMENTS))
(assert (! (not patient_has_finding_of_aminotransferase_above_3_times_upper_limit_of_normal_not_due_to_mast_cell_infiltration_now) :named REQ1_COMPONENT0_OTHER_REQUIREMENTS))
(assert (! (not patient_has_finding_of_bilirubin_above_protocol_limit_now) :named REQ2_COMPONENT0_OTHER_REQUIREMENTS))
(assert (! (not patient_has_finding_of_renal_impairment_egfr_below_30_or_creatinine_above_1_5_uln_now) :named REQ3_COMPONENT0_OTHER_REQUIREMENTS))
(assert (! (not (< patient_platelet_count_value_recorded_now_withunit_per_microliter 100000.0)) :named REQ4_COMPONENT0_OTHER_REQUIREMENTS))
(assert (! (not patient_has_diagnosis_of_cerebrovascular_accident_or_transient_ischemic_attack_inthepast1years) :named REQ5_COMPONENT0_OTHER_REQUIREMENTS))
(assert (! (not patient_has_finding_of_risk_of_intracranial_bleeding_now) :named REQ6_COMPONENT0_OTHER_REQUIREMENTS))
(assert (! (not patient_has_finding_of_primary_brain_malignancy_or_brain_metastases_now) :named REQ7_COMPONENT0_OTHER_REQUIREMENTS))
(assert (! (not patient_has_finding_of_uncontrolled_cardiovascular_disease_now) :named REQ8_COMPONENT0_OTHER_REQUIREMENTS))
(assert (! (not (or patient_is_pregnant_now patient_is_breastfeeding_now)) :named REQ10_COMPONENT0_OTHER_REQUIREMENTS))
(assert (! (not patient_has_undergone_major_surgery_inthepast14days) :named REQ11_COMPONENT0_OTHER_REQUIREMENTS))
(assert (! (not patient_has_hypersensitivity_to_avapritinib_now) :named REQ12_COMPONENT0_OTHER_REQUIREMENTS))
(assert (! (not patient_is_receiving_investigational_agent_now) :named REQ13_COMPONENT0_OTHER_REQUIREMENTS))
(assert (! (not patient_has_diagnosis_of_other_myeloproliferative_neoplasm_now) :named REQ14_COMPONENT0_OTHER_REQUIREMENTS))
