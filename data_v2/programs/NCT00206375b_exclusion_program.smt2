;; ===================== QUALIFIER LINKER =====================
;; Rule: add (qualifier => stem) only when BOTH are Bool; remove (stem => qualifier); drop ill-typed implications.
;; Added_aux=0 Removed_reverse=0 Removed_illtyped=0 Skipped_nonbool_pairs=0
;; =============================================================

;; Declarations/definitions (original + any auto-added Bool stems)
(declare-const patient_is_taking_medication_affecting_growth_now Bool)
(declare-const patient_is_taking_systemic_corticosteroid_now Bool)
(declare-const patient_is_taking_anabolic_steroid_now Bool)
(declare-const patient_has_finding_of_condition_affecting_growth_rate_now Bool)
(declare-const patient_has_diagnosis_of_growth_hormone_deficiency_now Bool)
(declare-const patient_has_diagnosis_of_cushing_syndrome_now Bool)
(declare-const patient_has_diagnosis_of_rickets_now Bool)
(declare-const patient_has_contraindication_to_growth_hormone_therapy_now Bool)
(declare-const patient_has_finding_of_active_neoplasm_now Bool)
(declare-const patient_has_finding_of_impaired_glucose_tolerance_now Bool)
(declare-const patient_has_diagnosis_of_neurofibromatosis_now Bool)
(declare-const patient_has_finding_of_hypertrophy_of_tonsils_and_adenoids_with_sleep_apnea_now Bool)
(declare-const patient_has_contraindication_to_gonadotropin_releasing_hormone_agonist_therapy_now Bool)
(declare-const patient_has_finding_of_severe_systemic_reaction_to_gonadotropin_releasing_hormone_agonist_inthehistory Bool)
(declare-const patient_has_diagnosis_of_osteopenia_now Bool)
(declare-const patient_has_diagnosis_of_osteoporosis_now Bool)
(declare-const patient_is_moving_to_location_without_pediatric_endocrinology_follow_up_now Bool)
(declare-const patient_is_unwilling_to_continue_study_now Bool)

;; Existing auxiliary assertions
(assert (! (=> (or patient_is_taking_systemic_corticosteroid_now patient_is_taking_anabolic_steroid_now) patient_is_taking_medication_affecting_growth_now) :named REQ0_AUXILIARY0))
(assert (! (=> (or patient_has_diagnosis_of_growth_hormone_deficiency_now patient_has_diagnosis_of_cushing_syndrome_now patient_has_diagnosis_of_rickets_now) patient_has_finding_of_condition_affecting_growth_rate_now) :named REQ1_AUXILIARY0))
(assert (! (=> (or patient_has_finding_of_active_neoplasm_now patient_has_finding_of_impaired_glucose_tolerance_now patient_has_diagnosis_of_neurofibromatosis_now patient_has_finding_of_hypertrophy_of_tonsils_and_adenoids_with_sleep_apnea_now) patient_has_contraindication_to_growth_hormone_therapy_now) :named REQ2_AUXILIARY0))
(assert (! (=> (or patient_has_finding_of_severe_systemic_reaction_to_gonadotropin_releasing_hormone_agonist_inthehistory patient_has_diagnosis_of_osteopenia_now patient_has_diagnosis_of_osteoporosis_now) patient_has_contraindication_to_gonadotropin_releasing_hormone_agonist_therapy_now) :named REQ2_AUXILIARY1))

;; Other kept assertions
(assert (! (not patient_is_taking_medication_affecting_growth_now) :named REQ0_COMPONENT0_OTHER_REQUIREMENTS))
(assert (! (not patient_has_finding_of_condition_affecting_growth_rate_now) :named REQ1_COMPONENT0_OTHER_REQUIREMENTS))
(assert (! (not patient_has_contraindication_to_growth_hormone_therapy_now) :named REQ2_COMPONENT0_OTHER_REQUIREMENTS))
(assert (! (not patient_has_contraindication_to_gonadotropin_releasing_hormone_agonist_therapy_now) :named REQ2_COMPONENT1_OTHER_REQUIREMENTS))
(assert (! (not patient_is_moving_to_location_without_pediatric_endocrinology_follow_up_now) :named REQ3_COMPONENT0_CAN_ALWAYS_GO_FROM_SATISFIED_TO_NOTSATISFIED))
(assert (! (not patient_is_unwilling_to_continue_study_now) :named REQ4_COMPONENT0_CAN_ALWAYS_GO_FROM_SATISFIED_TO_NOTSATISFIED))
