;; ===================== QUALIFIER LINKER =====================
;; Rule: add (qualifier => stem) only when BOTH are Bool; remove (stem => qualifier); drop ill-typed implications.
;; Added_aux=3 Removed_reverse=0 Removed_illtyped=0 Skipped_nonbool_pairs=0
;; =============================================================

;; Declarations/definitions (original + any auto-added Bool stems)
(declare-const patient_has_diagnosis_of_heart_disease_now@@severe Bool)
(declare-const patient_has_finding_of_liver_dysfunction_now Bool)
(declare-const patient_has_finding_of_kidney_dysfunction_now Bool)
(declare-const patient_has_finding_of_cognitive_dysfunction_now@@severe Bool)
(declare-const patient_has_finding_of_anxiety_or_depression_now@@severe Bool)
(declare-const patient_has_diagnosis_of_mental_disorder_inthehistory Bool)
(declare-const patient_has_diagnosis_of_cerebral_infarction_or_transient_ischemic_attack_inthepast3months Bool)
(declare-const patient_has_diagnosis_of_acute_myocardial_infarction_or_acute_coronary_syndrome_inthepast3months Bool)
(declare-const patient_has_diagnosis_of_parkinson_plus_syndrome_now Bool)
(declare-const patient_is_taking_drug_improving_cerebral_circulation_or_neural_excitability_now Bool)
(declare-const patient_has_diagnosis_of_heart_disease_now Bool)
(declare-const patient_has_finding_of_anxiety_or_depression_now Bool)
(declare-const patient_has_finding_of_cognitive_dysfunction_now Bool)

;; AUTO auxiliary (qualifier => stem) links [Bool→Bool]
(assert (! (=> patient_has_diagnosis_of_heart_disease_now@@severe patient_has_diagnosis_of_heart_disease_now) :named AUTO_AUXILIARY_QUAL_IMPLIES_STEM_0))
(assert (! (=> patient_has_finding_of_anxiety_or_depression_now@@severe patient_has_finding_of_anxiety_or_depression_now) :named AUTO_AUXILIARY_QUAL_IMPLIES_STEM_1))
(assert (! (=> patient_has_finding_of_cognitive_dysfunction_now@@severe patient_has_finding_of_cognitive_dysfunction_now) :named AUTO_AUXILIARY_QUAL_IMPLIES_STEM_2))

;; Other kept assertions
(assert (! (not patient_has_diagnosis_of_heart_disease_now@@severe) :named REQ0_COMPONENT0_OTHER_REQUIREMENTS))
(assert (! (not patient_has_finding_of_liver_dysfunction_now) :named REQ1_COMPONENT0_OTHER_REQUIREMENTS))
(assert (! (not patient_has_finding_of_kidney_dysfunction_now) :named REQ2_COMPONENT0_OTHER_REQUIREMENTS))
(assert (! (not patient_has_finding_of_cognitive_dysfunction_now@@severe) :named REQ3_COMPONENT0_OTHER_REQUIREMENTS))
(assert (! (not patient_has_finding_of_anxiety_or_depression_now@@severe) :named REQ4_COMPONENT0_OTHER_REQUIREMENTS))
(assert (! (not patient_has_diagnosis_of_mental_disorder_inthehistory) :named REQ5_COMPONENT0_OTHER_REQUIREMENTS))
(assert (! (not patient_has_diagnosis_of_cerebral_infarction_or_transient_ischemic_attack_inthepast3months) :named REQ6_COMPONENT0_OTHER_REQUIREMENTS))
(assert (! (not patient_has_diagnosis_of_acute_myocardial_infarction_or_acute_coronary_syndrome_inthepast3months) :named REQ7_COMPONENT0_OTHER_REQUIREMENTS))
(assert (! (not patient_has_diagnosis_of_parkinson_plus_syndrome_now) :named REQ8_COMPONENT0_OTHER_REQUIREMENTS))
(assert (! (not patient_is_taking_drug_improving_cerebral_circulation_or_neural_excitability_now) :named REQ9_COMPONENT0_OTHER_REQUIREMENTS))
