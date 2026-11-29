;; ===================== QUALIFIER LINKER =====================
;; Rule: add (qualifier => stem) only when BOTH are Bool; remove (stem => qualifier); drop ill-typed implications.
;; Added_aux=1 Removed_reverse=0 Removed_illtyped=0 Skipped_nonbool_pairs=0
;; =============================================================

;; Declarations/definitions (original + any auto-added Bool stems)
(declare-const patient_has_diagnosis_of_bipolar_disorder_now Bool)
(declare-const patient_has_diagnosis_of_schizophrenia_now Bool)
(declare-const patient_has_finding_of_alcohol_or_substance_dependence_now Bool)
(declare-const patient_has_finding_of_major_depressive_episode_now@@mixed_psychotic_melancholic_or_catatonic_features Bool)
(declare-const patient_has_finding_of_madrs_item_score_at_least_5_now Bool)
(declare-const patient_is_under_legal_protection_now Bool)
(declare-const patient_is_in_exclusion_period_from_another_protocol_now Bool)
(declare-const patient_is_not_affiliated_to_social_security_now Bool)
(declare-const patient_is_pregnant_now Bool)
(declare-const patient_is_breastfeeding_now Bool)
(declare-const patient_has_finding_of_major_depressive_episode_now Bool)

;; AUTO auxiliary (qualifier => stem) links [Bool→Bool]
(assert (! (=> patient_has_finding_of_major_depressive_episode_now@@mixed_psychotic_melancholic_or_catatonic_features patient_has_finding_of_major_depressive_episode_now) :named AUTO_AUXILIARY_QUAL_IMPLIES_STEM_0))

;; Other kept assertions
(assert (! (not (or patient_has_diagnosis_of_bipolar_disorder_now patient_has_diagnosis_of_schizophrenia_now patient_has_finding_of_alcohol_or_substance_dependence_now)) :named REQ0_COMPONENT0_OTHER_REQUIREMENTS))
(assert (! (not patient_has_finding_of_major_depressive_episode_now@@mixed_psychotic_melancholic_or_catatonic_features) :named REQ1_COMPONENT0_OTHER_REQUIREMENTS))
(assert (! (not patient_has_finding_of_madrs_item_score_at_least_5_now) :named REQ2_COMPONENT0_OTHER_REQUIREMENTS))
(assert (! (not patient_is_under_legal_protection_now) :named REQ3_COMPONENT0_OTHER_REQUIREMENTS))
(assert (! (not patient_is_in_exclusion_period_from_another_protocol_now) :named REQ4_COMPONENT0_OTHER_REQUIREMENTS))
(assert (! (not patient_is_not_affiliated_to_social_security_now) :named REQ5_COMPONENT0_OTHER_REQUIREMENTS))
(assert (! (not (or patient_is_pregnant_now patient_is_breastfeeding_now)) :named REQ6_COMPONENT0_OTHER_REQUIREMENTS))
