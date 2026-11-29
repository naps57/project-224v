;; ===================== QUALIFIER LINKER =====================
;; Rule: add (qualifier => stem) only when BOTH are Bool; remove (stem => qualifier); drop ill-typed implications.
;; Added_aux=3 Removed_reverse=0 Removed_illtyped=0 Skipped_nonbool_pairs=0
;; =============================================================

;; Declarations/definitions (original + any auto-added Bool stems)
(declare-const patient_hoehn_and_yahr_stage_value_recorded_now Real)
(declare-const patient_age_value_recorded_now_in_years Real)
(declare-const patient_has_finding_of_cognitive_impairment_now@@significant Bool)
(declare-const patient_has_diagnosis_of_dementia_now Bool)
(declare-const patient_has_diagnosis_of_depressive_disorder_now@@clinically_active Bool)
(declare-const patient_has_implanted_electronic_device_now Bool)
(declare-const patient_is_pregnant_now Bool)
(declare-const patient_has_childbearing_potential_now Bool)
(declare-const patient_is_breastfeeding_now Bool)
(declare-const patient_has_finding_of_cortical_atrophy_or_focal_brain_lesion_suggesting_non_idiopathic_disorder_now Bool)
(declare-const patient_has_finding_of_major_comorbidity_increasing_surgical_risk_now Bool)
(declare-const patient_has_undergone_intracranial_surgery_inthehistory Bool)
(declare-const patient_has_finding_of_seizure_inthehistory Bool)
(declare-const patient_has_finding_of_immunocompromised_state_now Bool)
(declare-const patient_has_finding_of_infectious_disease_now@@active Bool)
(declare-const patient_requires_diathermy_electroconvulsive_therapy_or_transcranial_magnetic_stimulation_now Bool)
(declare-const patient_is_unable_to_comply_with_follow_up_visits_now Bool)
(declare-const patient_is_unable_to_understand_or_sign_informed_consent_now Bool)
(declare-const patient_has_diagnosis_of_depressive_disorder_now Bool)
(declare-const patient_has_finding_of_cognitive_impairment_now Bool)
(declare-const patient_has_finding_of_infectious_disease_now Bool)

;; AUTO auxiliary (qualifier => stem) links [Bool→Bool]
(assert (! (=> patient_has_diagnosis_of_depressive_disorder_now@@clinically_active patient_has_diagnosis_of_depressive_disorder_now) :named AUTO_AUXILIARY_QUAL_IMPLIES_STEM_0))
(assert (! (=> patient_has_finding_of_cognitive_impairment_now@@significant patient_has_finding_of_cognitive_impairment_now) :named AUTO_AUXILIARY_QUAL_IMPLIES_STEM_1))
(assert (! (=> patient_has_finding_of_infectious_disease_now@@active patient_has_finding_of_infectious_disease_now) :named AUTO_AUXILIARY_QUAL_IMPLIES_STEM_2))

;; Other kept assertions
(assert (! (not (or patient_has_finding_of_cognitive_impairment_now@@significant patient_has_diagnosis_of_dementia_now)) :named REQ0_COMPONENT0_OTHER_REQUIREMENTS))
(assert (! (not patient_has_diagnosis_of_depressive_disorder_now@@clinically_active) :named REQ1_COMPONENT0_OTHER_REQUIREMENTS))
(assert (! (not (>= patient_hoehn_and_yahr_stage_value_recorded_now 5.0)) :named REQ2_COMPONENT0_OTHER_REQUIREMENTS))
(assert (! (not (> patient_age_value_recorded_now_in_years 80.0)) :named REQ3_COMPONENT0_OTHER_REQUIREMENTS))
(assert (! (not patient_has_implanted_electronic_device_now) :named REQ4_COMPONENT0_OTHER_REQUIREMENTS))
(assert (! (not (or patient_is_pregnant_now patient_has_childbearing_potential_now patient_is_breastfeeding_now)) :named REQ5_COMPONENT0_OTHER_REQUIREMENTS))
(assert (! (not patient_has_finding_of_cortical_atrophy_or_focal_brain_lesion_suggesting_non_idiopathic_disorder_now) :named REQ6_COMPONENT0_OTHER_REQUIREMENTS))
(assert (! (not patient_has_finding_of_major_comorbidity_increasing_surgical_risk_now) :named REQ7_COMPONENT0_OTHER_REQUIREMENTS))
(assert (! (not patient_has_undergone_intracranial_surgery_inthehistory) :named REQ8_COMPONENT0_OTHER_REQUIREMENTS))
(assert (! (not patient_has_finding_of_seizure_inthehistory) :named REQ9_COMPONENT0_OTHER_REQUIREMENTS))
(assert (! (not patient_has_finding_of_immunocompromised_state_now) :named REQ10_COMPONENT0_OTHER_REQUIREMENTS))
(assert (! (not patient_has_finding_of_infectious_disease_now@@active) :named REQ11_COMPONENT0_OTHER_REQUIREMENTS))
(assert (! (not patient_requires_diathermy_electroconvulsive_therapy_or_transcranial_magnetic_stimulation_now) :named REQ12_COMPONENT0_OTHER_REQUIREMENTS))
(assert (! (not patient_is_unable_to_comply_with_follow_up_visits_now) :named REQ13_COMPONENT0_CAN_ALWAYS_GO_FROM_SATISFIED_TO_NOTSATISFIED))
(assert (! (not patient_is_unable_to_understand_or_sign_informed_consent_now) :named REQ14_COMPONENT0_OTHER_REQUIREMENTS))
