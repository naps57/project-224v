;; ===================== QUALIFIER LINKER =====================
;; Rule: add (qualifier => stem) only when BOTH are Bool; remove (stem => qualifier); drop ill-typed implications.
;; Added_aux=2 Removed_reverse=0 Removed_illtyped=0 Skipped_nonbool_pairs=0
;; =============================================================

;; Declarations/definitions (original + any auto-added Bool stems)
(declare-const patient_has_hypersensitivity_to_zolpidem_now Bool)
(declare-const patient_has_diagnosis_of_obstructive_sleep_apnea_now Bool)
(declare-const patient_has_diagnosis_of_myasthenia_gravis_now Bool)
(declare-const patient_has_diagnosis_of_hepatic_insufficiency_now@@severe Bool)
(declare-const patient_has_finding_of_respiratory_depression_now@@acute_or_severe Bool)
(declare-const patient_has_diagnosis_of_psychotic_disorder_now Bool)
(declare-const patient_is_unable_or_unwilling_to_consent_now Bool)
(declare-const patient_is_taking_central_nervous_system_depressant_now Bool)
(declare-const patient_is_taking_cyp3a4_inhibitor_or_inducer_now Bool)
(declare-const patient_is_pregnant_now Bool)
(declare-const patient_is_breastfeeding_now Bool)
(declare-const patient_has_finding_of_alcohol_or_substance_abuse_inthehistory Bool)
(declare-const patient_is_employed_in_driving_or_heavy_machinery_role_now Bool)
(declare-const patient_is_participating_in_another_interventional_trial_now Bool)
(declare-const patient_has_diagnosis_of_hepatic_insufficiency_now Bool)
(declare-const patient_has_finding_of_respiratory_depression_now Bool)

;; AUTO auxiliary (qualifier => stem) links [Bool→Bool]
(assert (! (=> patient_has_diagnosis_of_hepatic_insufficiency_now@@severe patient_has_diagnosis_of_hepatic_insufficiency_now) :named AUTO_AUXILIARY_QUAL_IMPLIES_STEM_0))
(assert (! (=> patient_has_finding_of_respiratory_depression_now@@acute_or_severe patient_has_finding_of_respiratory_depression_now) :named AUTO_AUXILIARY_QUAL_IMPLIES_STEM_1))

;; Other kept assertions
(assert (! (not (or patient_has_hypersensitivity_to_zolpidem_now patient_has_diagnosis_of_obstructive_sleep_apnea_now patient_has_diagnosis_of_myasthenia_gravis_now patient_has_diagnosis_of_hepatic_insufficiency_now@@severe patient_has_finding_of_respiratory_depression_now@@acute_or_severe patient_has_diagnosis_of_psychotic_disorder_now)) :named REQ0_COMPONENT0_OTHER_REQUIREMENTS))
(assert (! (not patient_is_unable_or_unwilling_to_consent_now) :named REQ1_COMPONENT0_OTHER_REQUIREMENTS))
(assert (! (not patient_is_taking_central_nervous_system_depressant_now) :named REQ1_COMPONENT1_OTHER_REQUIREMENTS))
(assert (! (not patient_is_taking_cyp3a4_inhibitor_or_inducer_now) :named REQ1_COMPONENT2_OTHER_REQUIREMENTS))
(assert (! (not (or patient_is_pregnant_now patient_is_breastfeeding_now)) :named REQ1_COMPONENT3_OTHER_REQUIREMENTS))
(assert (! (not patient_has_finding_of_alcohol_or_substance_abuse_inthehistory) :named REQ1_COMPONENT4_OTHER_REQUIREMENTS))
(assert (! (not patient_is_employed_in_driving_or_heavy_machinery_role_now) :named REQ1_COMPONENT5_OTHER_REQUIREMENTS))
(assert (! (not patient_is_participating_in_another_interventional_trial_now) :named REQ1_COMPONENT6_OTHER_REQUIREMENTS))
