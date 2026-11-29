;; ===================== QUALIFIER LINKER =====================
;; Rule: add (qualifier => stem) only when BOTH are Bool; remove (stem => qualifier); drop ill-typed implications.
;; Added_aux=1 Removed_reverse=0 Removed_illtyped=0 Skipped_nonbool_pairs=0
;; =============================================================

;; Declarations/definitions (original + any auto-added Bool stems)
(declare-const patient_has_finding_of_major_executive_dysfunction_now Bool)
(declare-const patient_mattis_dementia_rating_scale_2_score_value_recorded_now Real)
(declare-const patient_has_finding_of_other_neurocognitive_impairment_now Bool)
(declare-const patient_beck_depression_inventory_ii_score_value_recorded_now Real)
(declare-const patient_has_finding_of_major_comorbidity_or_surgical_contraindication_now Bool)
(declare-const patient_requires_diathermy_tms_or_ect_now Bool)
(declare-const patient_has_undergone_intracranial_surgery_inthehistory Bool)
(declare-const patient_has_mri_incompatible_metallic_implant_in_head_now Bool)
(declare-const patient_has_active_implantable_device_now Bool)
(declare-const patient_is_pregnant_now Bool)
(declare-const patient_is_planning_pregnancy_during_study_now Bool)
(declare-const patient_is_breastfeeding_now Bool)
(declare-const patient_is_undergoing_investigational_drug_or_intervention_now Bool)
(declare-const patient_is_using_recreational_drugs_now@@other_than_medicinal_marijuana Bool)
(declare-const patient_is_using_recreational_drugs_now Bool)

;; AUTO auxiliary (qualifier => stem) links [Bool→Bool]
(assert (! (=> patient_is_using_recreational_drugs_now@@other_than_medicinal_marijuana patient_is_using_recreational_drugs_now) :named AUTO_AUXILIARY_QUAL_IMPLIES_STEM_0))

;; Other kept assertions
(assert (! (not patient_has_finding_of_major_executive_dysfunction_now) :named REQ0_COMPONENT0_OTHER_REQUIREMENTS))
(assert (! (not (<= patient_mattis_dementia_rating_scale_2_score_value_recorded_now 130.0)) :named REQ1_COMPONENT0_OTHER_REQUIREMENTS))
(assert (! (not patient_has_finding_of_other_neurocognitive_impairment_now) :named REQ2_COMPONENT0_OTHER_REQUIREMENTS))
(assert (! (not (> patient_beck_depression_inventory_ii_score_value_recorded_now 25.0)) :named REQ3_COMPONENT0_OTHER_REQUIREMENTS))
(assert (! (not patient_has_finding_of_major_comorbidity_or_surgical_contraindication_now) :named REQ4_COMPONENT0_OTHER_REQUIREMENTS))
(assert (! (not patient_requires_diathermy_tms_or_ect_now) :named REQ5_COMPONENT0_OTHER_REQUIREMENTS))
(assert (! (not patient_has_undergone_intracranial_surgery_inthehistory) :named REQ6_COMPONENT0_OTHER_REQUIREMENTS))
(assert (! (not patient_has_mri_incompatible_metallic_implant_in_head_now) :named REQ7_COMPONENT0_OTHER_REQUIREMENTS))
(assert (! (not patient_has_active_implantable_device_now) :named REQ8_COMPONENT0_OTHER_REQUIREMENTS))
(assert (! (not patient_is_pregnant_now) :named REQ9_COMPONENT0_OTHER_REQUIREMENTS))
(assert (! (not patient_is_planning_pregnancy_during_study_now) :named REQ9_COMPONENT1_CAN_ALWAYS_GO_FROM_SATISFIED_TO_NOTSATISFIED))
(assert (! (not patient_is_breastfeeding_now) :named REQ10_COMPONENT0_OTHER_REQUIREMENTS))
(assert (! (not patient_is_undergoing_investigational_drug_or_intervention_now) :named REQ11_COMPONENT0_OTHER_REQUIREMENTS))
(assert (! (not patient_is_using_recreational_drugs_now@@other_than_medicinal_marijuana) :named REQ12_COMPONENT0_OTHER_REQUIREMENTS))
