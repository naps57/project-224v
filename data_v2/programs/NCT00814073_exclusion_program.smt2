;; ===================== QUALIFIER LINKER =====================
;; Rule: add (qualifier => stem) only when BOTH are Bool; remove (stem => qualifier); drop ill-typed implications.
;; Added_aux=4 Removed_reverse=0 Removed_illtyped=0 Skipped_nonbool_pairs=0
;; =============================================================

;; Declarations/definitions (original + any auto-added Bool stems)
(declare-const patient_has_diagnosis_of_cutaneous_mastocytosis_now Bool)
(declare-const patient_has_diagnosis_of_systemic_mastocytosis_with_associated_hematologic_neoplasm_now Bool)
(declare-const patient_has_diagnosis_of_mast_cell_leukemia_now Bool)
(declare-const patient_has_diagnosis_of_aggressive_systemic_mastocytosis_now Bool)
(declare-const patient_has_undergone_tyrosine_kinase_inhibitor_therapy_inthehistory Bool)
(declare-const patient_has_finding_of_acute_coronary_syndrome_now@@recent Bool)
(declare-const patient_has_finding_of_acute_heart_failure_now@@recent Bool)
(declare-const patient_has_finding_of_ventricular_arrhythmia_now@@recent_and_significant Bool)
(declare-const patient_new_york_heart_association_class_value_recorded_now Real)
(declare-const patient_has_finding_of_syncope_of_unknown_etiology_inthepast3months Bool)
(declare-const patient_has_diagnosis_of_hypertensive_disorder_now@@uncontrolled_severe Bool)
(declare-const patient_has_finding_of_condition_detrimental_to_participation_per_physician_now Bool)
(declare-const patient_has_changed_symptomatic_mastocytosis_treatment_inthepast4weeks Bool)
(declare-const patient_has_undergone_administration_of_investigational_product_inthepast4weeks Bool)
(declare-const patient_has_diagnosis_of_hypertensive_disorder_now Bool)
(declare-const patient_has_finding_of_acute_coronary_syndrome_now Bool)
(declare-const patient_has_finding_of_acute_heart_failure_now Bool)
(declare-const patient_has_finding_of_ventricular_arrhythmia_now Bool)

;; AUTO auxiliary (qualifier => stem) links [Bool→Bool]
(assert (! (=> patient_has_diagnosis_of_hypertensive_disorder_now@@uncontrolled_severe patient_has_diagnosis_of_hypertensive_disorder_now) :named AUTO_AUXILIARY_QUAL_IMPLIES_STEM_0))
(assert (! (=> patient_has_finding_of_acute_coronary_syndrome_now@@recent patient_has_finding_of_acute_coronary_syndrome_now) :named AUTO_AUXILIARY_QUAL_IMPLIES_STEM_1))
(assert (! (=> patient_has_finding_of_acute_heart_failure_now@@recent patient_has_finding_of_acute_heart_failure_now) :named AUTO_AUXILIARY_QUAL_IMPLIES_STEM_2))
(assert (! (=> patient_has_finding_of_ventricular_arrhythmia_now@@recent_and_significant patient_has_finding_of_ventricular_arrhythmia_now) :named AUTO_AUXILIARY_QUAL_IMPLIES_STEM_3))

;; Other kept assertions
(assert (! (not (or patient_has_diagnosis_of_cutaneous_mastocytosis_now patient_has_diagnosis_of_systemic_mastocytosis_with_associated_hematologic_neoplasm_now patient_has_diagnosis_of_mast_cell_leukemia_now patient_has_diagnosis_of_aggressive_systemic_mastocytosis_now)) :named REQ0_COMPONENT0_OTHER_REQUIREMENTS))
(assert (! (not patient_has_undergone_tyrosine_kinase_inhibitor_therapy_inthehistory) :named REQ1_COMPONENT0_OTHER_REQUIREMENTS))
(assert (! (not (or patient_has_finding_of_acute_coronary_syndrome_now@@recent patient_has_finding_of_acute_heart_failure_now@@recent patient_has_finding_of_ventricular_arrhythmia_now@@recent_and_significant)) :named REQ2_COMPONENT0_OTHER_REQUIREMENTS))
(assert (! (not (>= patient_new_york_heart_association_class_value_recorded_now 3.0)) :named REQ2_COMPONENT1_OTHER_REQUIREMENTS))
(assert (! (not patient_has_finding_of_syncope_of_unknown_etiology_inthepast3months) :named REQ2_COMPONENT2_OTHER_REQUIREMENTS))
(assert (! (not patient_has_diagnosis_of_hypertensive_disorder_now@@uncontrolled_severe) :named REQ2_COMPONENT3_OTHER_REQUIREMENTS))
(assert (! (not patient_has_finding_of_condition_detrimental_to_participation_per_physician_now) :named REQ3_COMPONENT0_CAN_ALWAYS_GO_FROM_SATISFIED_TO_NOTSATISFIED))
(assert (! (not patient_has_changed_symptomatic_mastocytosis_treatment_inthepast4weeks) :named REQ4_COMPONENT0_OTHER_REQUIREMENTS))
(assert (! (not patient_has_undergone_administration_of_investigational_product_inthepast4weeks) :named REQ5_COMPONENT0_OTHER_REQUIREMENTS))
