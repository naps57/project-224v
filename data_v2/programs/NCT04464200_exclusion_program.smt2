;; ===================== QUALIFIER LINKER =====================
;; Rule: add (qualifier => stem) only when BOTH are Bool; remove (stem => qualifier); drop ill-typed implications.
;; Added_aux=2 Removed_reverse=0 Removed_illtyped=0 Skipped_nonbool_pairs=0
;; =============================================================

;; Declarations/definitions (original + any auto-added Bool stems)
(declare-const patient_ecog_performance_status_value_recorded_now Real)
(declare-const patient_has_finding_of_active_central_nervous_system_disease_now Bool)
(declare-const patient_is_pregnant_now Bool)
(declare-const patient_is_breastfeeding_now Bool)
(declare-const patient_left_ventricular_ejection_fraction_value_recorded_now_withunit_percent Real)
(declare-const patient_new_york_heart_association_class_value_recorded_now Real)
(declare-const patient_has_diagnosis_of_myocardial_infarction_inthepast6months Bool)
(declare-const patient_has_finding_of_ventricular_arrhythmia_or_unexplained_syncope_inthepast6months Bool)
(declare-const patient_has_finding_of_hiv_or_active_hepatitis_b_or_c_now Bool)
(declare-const patient_has_undergone_allogeneic_hematopoietic_cell_transplant_inthehistory Bool)
(declare-const patient_has_finding_of_allogeneic_transplant_within_3_months_or_active_gvhd_or_systemic_immunosuppression_now Bool)
(declare-const patient_has_finding_of_infectious_disease_now@@uncontrolled Bool)
(declare-const patient_has_diagnosis_of_malignant_neoplastic_disease_now@@concurrent_active_requiring_therapy Bool)
(declare-const patient_has_finding_of_clinically_significant_neurological_disorder_now Bool)
(declare-const patient_is_judged_ineligible_by_physician_now Bool)
(declare-const patient_has_diagnosis_of_malignant_neoplastic_disease_now Bool)
(declare-const patient_has_finding_of_infectious_disease_now Bool)

;; AUTO auxiliary (qualifier => stem) links [Bool→Bool]
(assert (! (=> patient_has_diagnosis_of_malignant_neoplastic_disease_now@@concurrent_active_requiring_therapy patient_has_diagnosis_of_malignant_neoplastic_disease_now) :named AUTO_AUXILIARY_QUAL_IMPLIES_STEM_0))
(assert (! (=> patient_has_finding_of_infectious_disease_now@@uncontrolled patient_has_finding_of_infectious_disease_now) :named AUTO_AUXILIARY_QUAL_IMPLIES_STEM_1))

;; Other kept assertions
(assert (! (not (>= patient_ecog_performance_status_value_recorded_now 2.0)) :named REQ0_COMPONENT0_OTHER_REQUIREMENTS))
(assert (! (not patient_has_finding_of_active_central_nervous_system_disease_now) :named REQ1_COMPONENT0_OTHER_REQUIREMENTS))
(assert (! (not (or patient_is_pregnant_now patient_is_breastfeeding_now)) :named REQ2_COMPONENT0_OTHER_REQUIREMENTS))
(assert (! (not (< patient_left_ventricular_ejection_fraction_value_recorded_now_withunit_percent 40.0)) :named REQ3_COMPONENT0_OTHER_REQUIREMENTS))
(assert (! true :named REQ4_COMPONENT0_OTHER_REQUIREMENTS))
(assert (! (not (>= patient_new_york_heart_association_class_value_recorded_now 3.0)) :named REQ5_COMPONENT0_OTHER_REQUIREMENTS))
(assert (! (not patient_has_diagnosis_of_myocardial_infarction_inthepast6months) :named REQ6_COMPONENT0_OTHER_REQUIREMENTS))
(assert (! (not patient_has_finding_of_ventricular_arrhythmia_or_unexplained_syncope_inthepast6months) :named REQ7_COMPONENT0_OTHER_REQUIREMENTS))
(assert (! (not patient_has_finding_of_hiv_or_active_hepatitis_b_or_c_now) :named REQ8_COMPONENT0_OTHER_REQUIREMENTS))
(assert (! (not (and patient_has_undergone_allogeneic_hematopoietic_cell_transplant_inthehistory patient_has_finding_of_allogeneic_transplant_within_3_months_or_active_gvhd_or_systemic_immunosuppression_now)) :named REQ9_COMPONENT0_OTHER_REQUIREMENTS))
(assert (! true :named REQ10_COMPONENT0_OTHER_REQUIREMENTS))
(assert (! (not patient_has_finding_of_infectious_disease_now@@uncontrolled) :named REQ11_COMPONENT0_OTHER_REQUIREMENTS))
(assert (! (not patient_has_diagnosis_of_malignant_neoplastic_disease_now@@concurrent_active_requiring_therapy) :named REQ12_COMPONENT0_OTHER_REQUIREMENTS))
(assert (! (not patient_has_finding_of_clinically_significant_neurological_disorder_now) :named REQ13_COMPONENT0_OTHER_REQUIREMENTS))
(assert (! (not patient_is_judged_ineligible_by_physician_now) :named REQ14_COMPONENT0_CAN_ALWAYS_GO_FROM_SATISFIED_TO_NOTSATISFIED))
