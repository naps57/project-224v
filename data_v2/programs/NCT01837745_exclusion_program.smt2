;; ===================== QUALIFIER LINKER =====================
;; Rule: add (qualifier => stem) only when BOTH are Bool; remove (stem => qualifier); drop ill-typed implications.
;; Added_aux=2 Removed_reverse=0 Removed_illtyped=0 Skipped_nonbool_pairs=0
;; =============================================================

;; Declarations/definitions (original + any auto-added Bool stems)
(declare-const patient_has_diagnosis_of_thyroid_carcinoma_now@@aggressive_histological_subtype Bool)
(declare-const patient_has_undergone_total_thyroidectomy_inthehistory Bool)
(declare-const patient_time_since_total_thyroidectomy_value_recorded_now_withunit_months Real)
(declare-const patient_has_finding_of_tnm_stage_excluded_now Bool)
(declare-const patient_has_finding_of_distant_metastasis_now Bool)
(declare-const patient_has_finding_of_abnormal_postoperative_neck_ultrasound_lateral_compartments_now Bool)
(declare-const patient_has_diagnosis_of_malignant_neoplastic_disease_now@@other_not_in_remission_2_years Bool)
(declare-const patient_is_taking_drug_affecting_thyroid_function_inthepast8weeks Bool)
(declare-const patient_has_undergone_radioactive_iodine_therapy_or_scan_inthehistory Bool)
(declare-const patient_is_pregnant_now Bool)
(declare-const patient_is_breastfeeding_now Bool)
(declare-const patient_has_finding_of_disorder_compromising_consent_or_compliance_now Bool)
(declare-const patient_has_diagnosis_of_malignant_neoplastic_disease_now Bool)
(declare-const patient_has_diagnosis_of_thyroid_carcinoma_now Bool)

;; AUTO auxiliary (qualifier => stem) links [Bool→Bool]
(assert (! (=> patient_has_diagnosis_of_malignant_neoplastic_disease_now@@other_not_in_remission_2_years patient_has_diagnosis_of_malignant_neoplastic_disease_now) :named AUTO_AUXILIARY_QUAL_IMPLIES_STEM_0))
(assert (! (=> patient_has_diagnosis_of_thyroid_carcinoma_now@@aggressive_histological_subtype patient_has_diagnosis_of_thyroid_carcinoma_now) :named AUTO_AUXILIARY_QUAL_IMPLIES_STEM_1))

;; Other kept assertions
(assert (! (not (not patient_has_undergone_total_thyroidectomy_inthehistory)) :named REQ0_COMPONENT0_OTHER_REQUIREMENTS))
(assert (! (not patient_has_diagnosis_of_thyroid_carcinoma_now@@aggressive_histological_subtype) :named REQ1_COMPONENT0_OTHER_REQUIREMENTS))
(assert (! (not (or (< patient_time_since_total_thyroidectomy_value_recorded_now_withunit_months 2.0) (> patient_time_since_total_thyroidectomy_value_recorded_now_withunit_months 5.0))) :named REQ2_COMPONENT0_OTHER_REQUIREMENTS))
(assert (! (not patient_has_finding_of_tnm_stage_excluded_now) :named REQ3_COMPONENT0_OTHER_REQUIREMENTS))
(assert (! (not patient_has_finding_of_distant_metastasis_now) :named REQ4_COMPONENT0_OTHER_REQUIREMENTS))
(assert (! (not patient_has_finding_of_abnormal_postoperative_neck_ultrasound_lateral_compartments_now) :named REQ5_COMPONENT0_OTHER_REQUIREMENTS))
(assert (! (not patient_has_diagnosis_of_malignant_neoplastic_disease_now@@other_not_in_remission_2_years) :named REQ6_COMPONENT0_OTHER_REQUIREMENTS))
(assert (! (not patient_is_taking_drug_affecting_thyroid_function_inthepast8weeks) :named REQ7_COMPONENT0_OTHER_REQUIREMENTS))
(assert (! (not patient_has_undergone_radioactive_iodine_therapy_or_scan_inthehistory) :named REQ8_COMPONENT0_OTHER_REQUIREMENTS))
(assert (! (not (or patient_is_pregnant_now patient_is_breastfeeding_now)) :named REQ9_COMPONENT0_OTHER_REQUIREMENTS))
(assert (! (not patient_has_finding_of_disorder_compromising_consent_or_compliance_now) :named REQ10_COMPONENT0_OTHER_REQUIREMENTS))
