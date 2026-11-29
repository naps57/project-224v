;; ===================== QUALIFIER LINKER =====================
;; Rule: add (qualifier => stem) only when BOTH are Bool; remove (stem => qualifier); drop ill-typed implications.
;; Added_aux=2 Removed_reverse=0 Removed_illtyped=0 Skipped_nonbool_pairs=0
;; =============================================================

;; Declarations/definitions (original + any auto-added Bool stems)
(declare-const patient_has_diagnosis_of_papillary_thyroid_carcinoma_now@@incidental_after_hemithyroidectomy_requiring_completion_thyroidectomy Bool)
(declare-const patient_has_undergone_therapeutic_lymph_node_dissection_now@@one_stage Bool)
(declare-const patient_has_undergone_operation_on_thyroid_gland_inthehistory Bool)
(declare-const patient_has_incomplete_follow_up_information_now Bool)
(declare-const patient_has_incomplete_histopathology_report_now Bool)
(declare-const patient_asa_physical_status_class_value_recorded_now Real)
(declare-const patient_has_diagnosis_of_papillary_thyroid_carcinoma_now Bool)
(declare-const patient_has_undergone_therapeutic_lymph_node_dissection_now Bool)

;; AUTO auxiliary (qualifier => stem) links [Bool→Bool]
(assert (! (=> patient_has_diagnosis_of_papillary_thyroid_carcinoma_now@@incidental_after_hemithyroidectomy_requiring_completion_thyroidectomy patient_has_diagnosis_of_papillary_thyroid_carcinoma_now) :named AUTO_AUXILIARY_QUAL_IMPLIES_STEM_0))
(assert (! (=> patient_has_undergone_therapeutic_lymph_node_dissection_now@@one_stage patient_has_undergone_therapeutic_lymph_node_dissection_now) :named AUTO_AUXILIARY_QUAL_IMPLIES_STEM_1))

;; Other kept assertions
(assert (! (not patient_has_diagnosis_of_papillary_thyroid_carcinoma_now@@incidental_after_hemithyroidectomy_requiring_completion_thyroidectomy) :named REQ0_COMPONENT0_OTHER_REQUIREMENTS))
(assert (! (not patient_has_undergone_therapeutic_lymph_node_dissection_now@@one_stage) :named REQ1_COMPONENT0_OTHER_REQUIREMENTS))
(assert (! (not patient_has_undergone_operation_on_thyroid_gland_inthehistory) :named REQ2_COMPONENT0_OTHER_REQUIREMENTS))
(assert (! (not patient_has_incomplete_follow_up_information_now) :named REQ3_COMPONENT0_OTHER_REQUIREMENTS))
(assert (! (not patient_has_incomplete_histopathology_report_now) :named REQ4_COMPONENT0_OTHER_REQUIREMENTS))
(assert (! (not (> patient_asa_physical_status_class_value_recorded_now 3.0)) :named REQ5_COMPONENT0_OTHER_REQUIREMENTS))
