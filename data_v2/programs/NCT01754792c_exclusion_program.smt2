;; ===================== QUALIFIER LINKER =====================
;; Rule: add (qualifier => stem) only when BOTH are Bool; remove (stem => qualifier); drop ill-typed implications.
;; Added_aux=0 Removed_reverse=0 Removed_illtyped=0 Skipped_nonbool_pairs=0
;; =============================================================

;; Declarations/definitions (original + any auto-added Bool stems)
(declare-const patient_hemoglobin_a1c_value_recorded_now_withunit_percent Real)
(declare-const patient_has_finding_of_morbid_obesity_now Bool)
(declare-const patient_has_diagnosis_of_type_1_diabetes_mellitus_now Bool)
(declare-const patient_has_finding_of_untreated_heart_liver_thyroid_or_kidney_disease_now Bool)
(declare-const patient_has_diagnosis_of_neoplastic_disease_now Bool)
(declare-const patient_fasting_triglyceride_value_recorded_now_withunit_mg_per_dl Real)
(declare-const patient_is_taking_drug_influencing_inflammation_or_insulin_sensitivity_now Bool)
(declare-const patient_is_taking_insulin_containing_product_now Bool)
(declare-const patient_is_taking_intestinal_disaccharidase_inhibitor_now Bool)

;; Other kept assertions
(assert (! (not patient_has_finding_of_morbid_obesity_now) :named REQ0_COMPONENT0_OTHER_REQUIREMENTS))
(assert (! (not patient_has_diagnosis_of_type_1_diabetes_mellitus_now) :named REQ1_COMPONENT0_OTHER_REQUIREMENTS))
(assert (! (not patient_has_finding_of_untreated_heart_liver_thyroid_or_kidney_disease_now) :named REQ2_COMPONENT0_OTHER_REQUIREMENTS))
(assert (! (not patient_has_diagnosis_of_neoplastic_disease_now) :named REQ3_COMPONENT0_OTHER_REQUIREMENTS))
(assert (! (not (> patient_fasting_triglyceride_value_recorded_now_withunit_mg_per_dl 400.0)) :named REQ4_COMPONENT0_OTHER_REQUIREMENTS))
(assert (! (not patient_is_taking_drug_influencing_inflammation_or_insulin_sensitivity_now) :named REQ5_COMPONENT0_OTHER_REQUIREMENTS))
(assert (! (not (>= patient_hemoglobin_a1c_value_recorded_now_withunit_percent 8.0)) :named REQ6_COMPONENT0_OTHER_REQUIREMENTS))
(assert (! (not (or patient_is_taking_insulin_containing_product_now patient_is_taking_intestinal_disaccharidase_inhibitor_now)) :named REQ6_COMPONENT1_OTHER_REQUIREMENTS))
