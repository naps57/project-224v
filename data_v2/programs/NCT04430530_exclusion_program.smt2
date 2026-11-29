;; ===================== QUALIFIER LINKER =====================
;; Rule: add (qualifier => stem) only when BOTH are Bool; remove (stem => qualifier); drop ill-typed implications.
;; Added_aux=1 Removed_reverse=0 Removed_illtyped=0 Skipped_nonbool_pairs=0
;; =============================================================

;; Declarations/definitions (original + any auto-added Bool stems)
(declare-const patient_has_finding_of_other_active_disease_complicating_assessment_now Bool)
(declare-const patient_has_finding_of_infectious_disease_now@@uncontrolled Bool)
(declare-const patient_has_diagnosis_of_human_immunodeficiency_virus_infection_now Bool)
(declare-const patient_has_finding_of_active_hepatitis_b_or_c_now Bool)
(declare-const patient_is_pregnant_now Bool)
(declare-const patient_is_breastfeeding_now Bool)
(declare-const patient_is_undergoing_systemic_steroid_therapy_inthepast1weeks Bool)
(declare-const patient_is_judged_unable_to_cooperate_with_evaluation_now Bool)
(declare-const patient_has_finding_of_infectious_disease_now Bool)

;; AUTO auxiliary (qualifier => stem) links [Bool→Bool]
(assert (! (=> patient_has_finding_of_infectious_disease_now@@uncontrolled patient_has_finding_of_infectious_disease_now) :named AUTO_AUXILIARY_QUAL_IMPLIES_STEM_0))

;; Other kept assertions
(assert (! (not patient_has_finding_of_other_active_disease_complicating_assessment_now) :named REQ0_COMPONENT0_OTHER_REQUIREMENTS))
(assert (! (not patient_has_finding_of_infectious_disease_now@@uncontrolled) :named REQ1_COMPONENT0_OTHER_REQUIREMENTS))
(assert (! (not patient_has_diagnosis_of_human_immunodeficiency_virus_infection_now) :named REQ2_COMPONENT0_OTHER_REQUIREMENTS))
(assert (! (not patient_has_finding_of_active_hepatitis_b_or_c_now) :named REQ3_COMPONENT0_OTHER_REQUIREMENTS))
(assert (! (not (or patient_is_pregnant_now patient_is_breastfeeding_now)) :named REQ4_COMPONENT0_OTHER_REQUIREMENTS))
(assert (! (not patient_is_undergoing_systemic_steroid_therapy_inthepast1weeks) :named REQ5_COMPONENT0_OTHER_REQUIREMENTS))
(assert (! (not patient_is_judged_unable_to_cooperate_with_evaluation_now) :named REQ6_COMPONENT0_CAN_ALWAYS_GO_FROM_SATISFIED_TO_NOTSATISFIED))
