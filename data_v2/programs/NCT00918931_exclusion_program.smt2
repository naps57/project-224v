;; ===================== QUALIFIER LINKER =====================
;; Rule: add (qualifier => stem) only when BOTH are Bool; remove (stem => qualifier); drop ill-typed implications.
;; Added_aux=5 Removed_reverse=0 Removed_illtyped=0 Skipped_nonbool_pairs=0
;; =============================================================

;; Declarations/definitions (original + any auto-added Bool stems)
(declare-const patient_has_finding_of_cytopenia_grade_3_or_4_now Bool)
(declare-const patient_has_finding_of_cytopenia_grade_3_or_4_now@@due_to_systemic_mastocytosis Bool)
(declare-const patient_has_undergone_treatment_for_systemic_mastocytosis_inthepast4weeks Bool)
(declare-const patient_is_undergoing_systemic_corticosteroid_therapy_now@@chronic_above_10_mg_prednisone_equivalent_per_day Bool)
(declare-const patient_is_taking_immunosuppressant_now@@chronic Bool)
(declare-const patient_has_diagnosis_of_malignant_neoplastic_disease_inthepast3years@@other_than_treated_cervical_carcinoma_or_skin_basal_or_squamous_cell_carcinoma Bool)
(declare-const patient_has_finding_of_medical_disease_now@@severe_or_uncontrolled_compromising_participation Bool)
(declare-const patient_has_diagnosis_of_human_immunodeficiency_virus_infection_inthehistory Bool)
(declare-const patient_is_pregnant_now Bool)
(declare-const patient_is_breastfeeding_now Bool)
(declare-const patient_has_hypersensitivity_to_obatoclax_or_excipients_now Bool)
(declare-const patient_is_unwilling_or_unable_to_comply_with_protocol_now Bool)
(declare-const patient_has_diagnosis_of_malignant_neoplastic_disease_inthepast3years Bool)
(declare-const patient_has_finding_of_medical_disease_now Bool)
(declare-const patient_is_taking_immunosuppressant_now Bool)
(declare-const patient_is_undergoing_systemic_corticosteroid_therapy_now Bool)

;; AUTO auxiliary (qualifier => stem) links [Bool→Bool]
(assert (! (=> patient_has_diagnosis_of_malignant_neoplastic_disease_inthepast3years@@other_than_treated_cervical_carcinoma_or_skin_basal_or_squamous_cell_carcinoma patient_has_diagnosis_of_malignant_neoplastic_disease_inthepast3years) :named AUTO_AUXILIARY_QUAL_IMPLIES_STEM_0))
(assert (! (=> patient_has_finding_of_cytopenia_grade_3_or_4_now@@due_to_systemic_mastocytosis patient_has_finding_of_cytopenia_grade_3_or_4_now) :named AUTO_AUXILIARY_QUAL_IMPLIES_STEM_1))
(assert (! (=> patient_has_finding_of_medical_disease_now@@severe_or_uncontrolled_compromising_participation patient_has_finding_of_medical_disease_now) :named AUTO_AUXILIARY_QUAL_IMPLIES_STEM_2))
(assert (! (=> patient_is_taking_immunosuppressant_now@@chronic patient_is_taking_immunosuppressant_now) :named AUTO_AUXILIARY_QUAL_IMPLIES_STEM_3))
(assert (! (=> patient_is_undergoing_systemic_corticosteroid_therapy_now@@chronic_above_10_mg_prednisone_equivalent_per_day patient_is_undergoing_systemic_corticosteroid_therapy_now) :named AUTO_AUXILIARY_QUAL_IMPLIES_STEM_4))

;; Other kept assertions
(assert (! (not (and patient_has_finding_of_cytopenia_grade_3_or_4_now (not patient_has_finding_of_cytopenia_grade_3_or_4_now@@due_to_systemic_mastocytosis))) :named REQ0_COMPONENT0_OTHER_REQUIREMENTS))
(assert (! (not patient_has_undergone_treatment_for_systemic_mastocytosis_inthepast4weeks) :named REQ1_COMPONENT0_OTHER_REQUIREMENTS))
(assert (! (not (or patient_is_undergoing_systemic_corticosteroid_therapy_now@@chronic_above_10_mg_prednisone_equivalent_per_day patient_is_taking_immunosuppressant_now@@chronic)) :named REQ2_COMPONENT0_OTHER_REQUIREMENTS))
(assert (! (not patient_has_diagnosis_of_malignant_neoplastic_disease_inthepast3years@@other_than_treated_cervical_carcinoma_or_skin_basal_or_squamous_cell_carcinoma) :named REQ3_COMPONENT0_OTHER_REQUIREMENTS))
(assert (! (not patient_has_finding_of_medical_disease_now@@severe_or_uncontrolled_compromising_participation) :named REQ4_COMPONENT0_OTHER_REQUIREMENTS))
(assert (! (not patient_has_diagnosis_of_human_immunodeficiency_virus_infection_inthehistory) :named REQ5_COMPONENT0_OTHER_REQUIREMENTS))
(assert (! (not (or patient_is_pregnant_now patient_is_breastfeeding_now)) :named REQ6_COMPONENT0_OTHER_REQUIREMENTS))
(assert (! (not patient_has_hypersensitivity_to_obatoclax_or_excipients_now) :named REQ7_COMPONENT0_OTHER_REQUIREMENTS))
(assert (! (not patient_is_unwilling_or_unable_to_comply_with_protocol_now) :named REQ8_COMPONENT0_CAN_ALWAYS_GO_FROM_SATISFIED_TO_NOTSATISFIED))
