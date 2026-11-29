;; ===================== QUALIFIER LINKER =====================
;; Rule: add (qualifier => stem) only when BOTH are Bool; remove (stem => qualifier); drop ill-typed implications.
;; Added_aux=2 Removed_reverse=0 Removed_illtyped=0 Skipped_nonbool_pairs=0
;; =============================================================

;; Declarations/definitions (original + any auto-added Bool stems)
(declare-const patient_has_diagnosis_of_calcium_renal_calculus_now Bool)
(declare-const patient_age_value_recorded_now_in_years Real)
(declare-const patient_has_finding_of_serious_disease_now@@additional Bool)
(declare-const patient_is_pregnant_now Bool)
(declare-const patient_has_positive_urine_culture_now Bool)
(declare-const patient_has_diagnosis_of_malignant_neoplastic_disease_now@@active Bool)
(declare-const patient_has_finding_of_recurrent_urinary_tract_infection_now Bool)
(declare-const patient_has_finding_of_gross_hematuria_now Bool)
(declare-const patient_is_taking_thiazide_now Bool)
(declare-const patient_is_willing_to_stop_thiazide_for_2_weeks_now Bool)
(declare-const patient_is_unable_to_provide_informed_consent_now Bool)
(declare-const patient_is_refused_by_investigator_now Bool)
(declare-const patient_has_diagnosis_of_malignant_neoplastic_disease_now Bool)
(declare-const patient_has_finding_of_serious_disease_now Bool)

;; AUTO auxiliary (qualifier => stem) links [Bool→Bool]
(assert (! (=> patient_has_diagnosis_of_malignant_neoplastic_disease_now@@active patient_has_diagnosis_of_malignant_neoplastic_disease_now) :named AUTO_AUXILIARY_QUAL_IMPLIES_STEM_0))
(assert (! (=> patient_has_finding_of_serious_disease_now@@additional patient_has_finding_of_serious_disease_now) :named AUTO_AUXILIARY_QUAL_IMPLIES_STEM_1))

;; Other kept assertions
(assert (! (not (not patient_has_diagnosis_of_calcium_renal_calculus_now)) :named REQ0_COMPONENT0_OTHER_REQUIREMENTS))
(assert (! (not (< patient_age_value_recorded_now_in_years 19.0)) :named REQ1_COMPONENT0_OTHER_REQUIREMENTS))
(assert (! (not patient_has_finding_of_serious_disease_now@@additional) :named REQ2_COMPONENT0_OTHER_REQUIREMENTS))
(assert (! (not patient_is_pregnant_now) :named REQ3_COMPONENT0_OTHER_REQUIREMENTS))
(assert (! (not patient_has_positive_urine_culture_now) :named REQ4_COMPONENT0_OTHER_REQUIREMENTS))
(assert (! (not patient_has_diagnosis_of_malignant_neoplastic_disease_now@@active) :named REQ5_COMPONENT0_OTHER_REQUIREMENTS))
(assert (! (not patient_has_finding_of_recurrent_urinary_tract_infection_now) :named REQ6_COMPONENT0_OTHER_REQUIREMENTS))
(assert (! (not patient_has_finding_of_gross_hematuria_now) :named REQ7_COMPONENT0_OTHER_REQUIREMENTS))
(assert (! (not (and patient_is_taking_thiazide_now (not patient_is_willing_to_stop_thiazide_for_2_weeks_now))) :named REQ8_COMPONENT0_OTHER_REQUIREMENTS))
(assert (! (not patient_is_unable_to_provide_informed_consent_now) :named REQ9_COMPONENT0_OTHER_REQUIREMENTS))
(assert (! (not patient_is_refused_by_investigator_now) :named REQ10_COMPONENT0_CAN_ALWAYS_GO_FROM_SATISFIED_TO_NOTSATISFIED))
