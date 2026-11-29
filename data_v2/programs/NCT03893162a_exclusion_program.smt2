;; ===================== QUALIFIER LINKER =====================
;; Rule: add (qualifier => stem) only when BOTH are Bool; remove (stem => qualifier); drop ill-typed implications.
;; Added_aux=2 Removed_reverse=0 Removed_illtyped=0 Skipped_nonbool_pairs=0
;; =============================================================

;; Declarations/definitions (original + any auto-added Bool stems)
(declare-const patient_has_diagnosis_of_eating_disorder_now Bool)
(declare-const patient_has_diagnosis_of_bipolar_disorder_now Bool)
(declare-const patient_has_diagnosis_of_schizophrenia_now Bool)
(declare-const patient_has_finding_of_psychotic_symptoms_now Bool)
(declare-const patient_has_finding_of_substance_dependence_inthepast1years@@except_caffeine Bool)
(declare-const patient_has_finding_of_suicidal_ideation_now@@active Bool)
(declare-const patient_is_taking_probiotic_inthepast2weeks Bool)
(declare-const patient_is_taking_antibiotic_inthepast12weeks Bool)
(declare-const patient_has_allergy_to_biokult_component_inthehistory Bool)
(declare-const patient_has_diagnosis_of_systemic_disease_inthehistory Bool)
(declare-const patient_has_finding_of_significant_gastrointestinal_disease_now Bool)
(declare-const patient_has_undergone_major_gastrointestinal_surgery_inthehistory Bool)
(declare-const patient_is_pregnant_now Bool)
(declare-const patient_is_breastfeeding_now Bool)
(declare-const patient_is_following_unrepresentative_diet_now Bool)
(declare-const patient_is_taking_antacid_ppi_laxative_or_antidiarrheal_now Bool)
(declare-const patient_has_finding_of_substance_dependence_inthepast1years Bool)
(declare-const patient_has_finding_of_suicidal_ideation_now Bool)

;; AUTO auxiliary (qualifier => stem) links [Bool→Bool]
(assert (! (=> patient_has_finding_of_substance_dependence_inthepast1years@@except_caffeine patient_has_finding_of_substance_dependence_inthepast1years) :named AUTO_AUXILIARY_QUAL_IMPLIES_STEM_0))
(assert (! (=> patient_has_finding_of_suicidal_ideation_now@@active patient_has_finding_of_suicidal_ideation_now) :named AUTO_AUXILIARY_QUAL_IMPLIES_STEM_1))

;; Other kept assertions
(assert (! (not (or patient_has_diagnosis_of_eating_disorder_now patient_has_diagnosis_of_bipolar_disorder_now patient_has_diagnosis_of_schizophrenia_now patient_has_finding_of_psychotic_symptoms_now)) :named REQ0_COMPONENT0_OTHER_REQUIREMENTS))
(assert (! (not patient_has_finding_of_substance_dependence_inthepast1years@@except_caffeine) :named REQ1_COMPONENT0_OTHER_REQUIREMENTS))
(assert (! (not patient_has_finding_of_suicidal_ideation_now@@active) :named REQ2_COMPONENT0_OTHER_REQUIREMENTS))
(assert (! (not patient_is_taking_probiotic_inthepast2weeks) :named REQ3_COMPONENT0_OTHER_REQUIREMENTS))
(assert (! (not patient_is_taking_antibiotic_inthepast12weeks) :named REQ4_COMPONENT0_OTHER_REQUIREMENTS))
(assert (! (not patient_has_allergy_to_biokult_component_inthehistory) :named REQ5_COMPONENT0_OTHER_REQUIREMENTS))
(assert (! (not patient_has_diagnosis_of_systemic_disease_inthehistory) :named REQ6_COMPONENT0_OTHER_REQUIREMENTS))
(assert (! (not (or patient_has_finding_of_significant_gastrointestinal_disease_now patient_has_undergone_major_gastrointestinal_surgery_inthehistory)) :named REQ7_COMPONENT0_OTHER_REQUIREMENTS))
(assert (! (not (or patient_is_pregnant_now patient_is_breastfeeding_now)) :named REQ8_COMPONENT0_OTHER_REQUIREMENTS))
(assert (! (not patient_is_following_unrepresentative_diet_now) :named REQ9_COMPONENT0_OTHER_REQUIREMENTS))
(assert (! (not patient_is_taking_antacid_ppi_laxative_or_antidiarrheal_now) :named REQ10_COMPONENT0_OTHER_REQUIREMENTS))
