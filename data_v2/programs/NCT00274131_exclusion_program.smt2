;; ===================== QUALIFIER LINKER =====================
;; Rule: add (qualifier => stem) only when BOTH are Bool; remove (stem => qualifier); drop ill-typed implications.
;; Added_aux=3 Removed_reverse=0 Removed_illtyped=0 Skipped_nonbool_pairs=0
;; =============================================================

;; Declarations/definitions (original + any auto-added Bool stems)
(declare-const patient_has_finding_of_psychiatric_symptom_now Bool)
(declare-const patient_has_finding_of_symptomatic_orthostatic_hypotension_now Bool)
(declare-const patient_systolic_blood_pressure_value_recorded_now_withunit_mm_hg Real)
(declare-const patient_has_diagnosis_of_heart_disease_now@@severe Bool)
(declare-const patient_has_diagnosis_of_kidney_disease_now@@severe Bool)
(declare-const patient_has_diagnosis_of_liver_disease_now@@severe Bool)
(declare-const patient_has_diagnosis_of_epilepsy_inthehistory Bool)
(declare-const patient_is_pregnant_now Bool)
(declare-const patient_is_possibly_pregnant_now Bool)
(declare-const patient_is_breastfeeding_now Bool)
(declare-const patient_has_undergone_administration_of_investigational_product_inthepast6months Bool)
(declare-const patient_is_incompetent_to_give_consent_now Bool)
(declare-const patient_is_judged_ineligible_by_investigator_now Bool)
(declare-const patient_has_diagnosis_of_heart_disease_now Bool)
(declare-const patient_has_diagnosis_of_kidney_disease_now Bool)
(declare-const patient_has_diagnosis_of_liver_disease_now Bool)

;; Existing auxiliary assertions
(assert (! (=> patient_is_pregnant_now patient_is_possibly_pregnant_now) :named REQ5_AUXILIARY0))

;; AUTO auxiliary (qualifier => stem) links [Bool→Bool]
(assert (! (=> patient_has_diagnosis_of_heart_disease_now@@severe patient_has_diagnosis_of_heart_disease_now) :named AUTO_AUXILIARY_QUAL_IMPLIES_STEM_0))
(assert (! (=> patient_has_diagnosis_of_kidney_disease_now@@severe patient_has_diagnosis_of_kidney_disease_now) :named AUTO_AUXILIARY_QUAL_IMPLIES_STEM_1))
(assert (! (=> patient_has_diagnosis_of_liver_disease_now@@severe patient_has_diagnosis_of_liver_disease_now) :named AUTO_AUXILIARY_QUAL_IMPLIES_STEM_2))

;; Other kept assertions
(assert (! (not patient_has_finding_of_psychiatric_symptom_now) :named REQ0_COMPONENT0_OTHER_REQUIREMENTS))
(assert (! (not patient_has_finding_of_symptomatic_orthostatic_hypotension_now) :named REQ1_COMPONENT0_OTHER_REQUIREMENTS))
(assert (! (not (< patient_systolic_blood_pressure_value_recorded_now_withunit_mm_hg 100.0)) :named REQ2_COMPONENT0_OTHER_REQUIREMENTS))
(assert (! (not (or patient_has_diagnosis_of_heart_disease_now@@severe patient_has_diagnosis_of_kidney_disease_now@@severe patient_has_diagnosis_of_liver_disease_now@@severe)) :named REQ3_COMPONENT0_OTHER_REQUIREMENTS))
(assert (! (not patient_has_diagnosis_of_epilepsy_inthehistory) :named REQ4_COMPONENT0_OTHER_REQUIREMENTS))
(assert (! (not (or patient_is_possibly_pregnant_now patient_is_breastfeeding_now)) :named REQ5_COMPONENT0_OTHER_REQUIREMENTS))
(assert (! (not patient_has_undergone_administration_of_investigational_product_inthepast6months) :named REQ6_COMPONENT0_OTHER_REQUIREMENTS))
(assert (! (not patient_is_incompetent_to_give_consent_now) :named REQ7_COMPONENT0_OTHER_REQUIREMENTS))
(assert (! (not patient_is_judged_ineligible_by_investigator_now) :named REQ8_COMPONENT0_CAN_ALWAYS_GO_FROM_SATISFIED_TO_NOTSATISFIED))
