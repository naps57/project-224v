;; ===================== QUALIFIER LINKER =====================
;; Rule: add (qualifier => stem) only when BOTH are Bool; remove (stem => qualifier); drop ill-typed implications.
;; Added_aux=0 Removed_reverse=0 Removed_illtyped=0 Skipped_nonbool_pairs=0
;; =============================================================

;; Declarations/definitions (original + any auto-added Bool stems)
(declare-const patient_is_pregnant_now Bool)
(declare-const patient_is_breastfeeding_now Bool)
(declare-const patient_time_since_pregnancy_value_recorded_now_withunit_months Real)
(declare-const patient_is_planning_pregnancy_or_stopping_contraception_inthefuture12months Bool)
(declare-const patient_has_finding_of_allergy_to_vaccine_component_inthehistory Bool)
(declare-const patient_has_finding_of_life_threatening_medical_condition_now Bool)
(declare-const patient_has_undergone_administration_of_investigational_product_inthepast30days Bool)
(declare-const patient_has_undergone_hpv_vaccination_inthehistory Bool)
(declare-const patient_has_diagnosis_of_malignant_neoplasm_of_cervix_inthehistory Bool)
(declare-const patient_has_undergone_hysterectomy_inthehistory Bool)

;; Other kept assertions
(assert (! (not (or patient_is_pregnant_now patient_is_breastfeeding_now)) :named REQ0_COMPONENT0_OTHER_REQUIREMENTS))
(assert (! (not (< patient_time_since_pregnancy_value_recorded_now_withunit_months 3.0)) :named REQ0_COMPONENT1_OTHER_REQUIREMENTS))
(assert (! (not patient_is_planning_pregnancy_or_stopping_contraception_inthefuture12months) :named REQ1_COMPONENT0_CAN_ALWAYS_GO_FROM_SATISFIED_TO_NOTSATISFIED))
(assert (! (not patient_has_finding_of_allergy_to_vaccine_component_inthehistory) :named REQ2_COMPONENT0_OTHER_REQUIREMENTS))
(assert (! (not patient_has_finding_of_life_threatening_medical_condition_now) :named REQ3_COMPONENT0_OTHER_REQUIREMENTS))
(assert (! (not patient_has_undergone_administration_of_investigational_product_inthepast30days) :named REQ4_COMPONENT0_OTHER_REQUIREMENTS))
(assert (! (not patient_has_undergone_hpv_vaccination_inthehistory) :named REQ5_COMPONENT0_OTHER_REQUIREMENTS))
(assert (! (not (or patient_has_diagnosis_of_malignant_neoplasm_of_cervix_inthehistory patient_has_undergone_hysterectomy_inthehistory)) :named REQ6_COMPONENT0_OTHER_REQUIREMENTS))
