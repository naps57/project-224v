;; ===================== QUALIFIER LINKER =====================
;; Rule: add (qualifier => stem) only when BOTH are Bool; remove (stem => qualifier); drop ill-typed implications.
;; Added_aux=1 Removed_reverse=0 Removed_illtyped=0 Skipped_nonbool_pairs=0
;; =============================================================

;; Declarations/definitions (original + any auto-added Bool stems)
(declare-const patient_has_diagnosis_of_granulomatosis_with_polyangiitis_now Bool)
(declare-const patient_has_diagnosis_of_microscopic_polyangiitis_now Bool)
(declare-const patient_has_diagnosis_of_eosinophilic_granulomatosis_with_polyangiitis_now Bool)
(declare-const patient_has_diagnosis_of_takayasu_arteritis_now Bool)
(declare-const patient_has_diagnosis_of_giant_cell_arteritis_now Bool)
(declare-const patient_has_diagnosis_of_polyarteritis_nodosa_now Bool)
(declare-const patient_has_diagnosis_of_cogan_syndrome_now Bool)
(declare-const patient_has_diagnosis_of_behcet_syndrome_now Bool)
(declare-const patient_has_diagnosis_of_sarcoidosis_now Bool)
(declare-const patient_has_diagnosis_of_mucocutaneous_lymph_node_syndrome_now Bool)
(declare-const patient_has_diagnosis_of_tuberculosis_now Bool)
(declare-const patient_has_diagnosis_of_atypical_mycobacterial_infection_now Bool)
(declare-const patient_has_diagnosis_of_deep_mycosis_now Bool)
(declare-const patient_has_diagnosis_of_lymphoma_now Bool)
(declare-const patient_has_diagnosis_of_lymphomatoid_granulomatosis_now Bool)
(declare-const patient_has_diagnosis_of_malignant_neoplastic_disease_now@@mimics_anca_associated_vasculitis Bool)
(declare-const patient_has_diagnosis_of_cryoglobulinemic_vasculitis_now Bool)
(declare-const patient_has_diagnosis_of_systemic_lupus_erythematosus_now Bool)
(declare-const patient_has_diagnosis_of_rheumatoid_arthritis_now Bool)
(declare-const patient_has_diagnosis_of_mixed_connective_tissue_disease_now Bool)
(declare-const patient_has_diagnosis_of_overlap_autoimmune_syndrome_now Bool)
(declare-const patient_has_diagnosis_of_malignant_neoplastic_disease_now Bool)

;; AUTO auxiliary (qualifier => stem) links [Bool→Bool]
(assert (! (=> patient_has_diagnosis_of_malignant_neoplastic_disease_now@@mimics_anca_associated_vasculitis patient_has_diagnosis_of_malignant_neoplastic_disease_now) :named AUTO_AUXILIARY_QUAL_IMPLIES_STEM_0))

;; Other kept assertions
(assert (! (not (and patient_has_diagnosis_of_granulomatosis_with_polyangiitis_now patient_has_diagnosis_of_microscopic_polyangiitis_now)) :named REQ0_COMPONENT0_OTHER_REQUIREMENTS))
(assert (! (not patient_has_diagnosis_of_eosinophilic_granulomatosis_with_polyangiitis_now) :named REQ1_COMPONENT0_OTHER_REQUIREMENTS))
(assert (! (not patient_has_diagnosis_of_takayasu_arteritis_now) :named REQ2_COMPONENT0_OTHER_REQUIREMENTS))
(assert (! (not patient_has_diagnosis_of_giant_cell_arteritis_now) :named REQ3_COMPONENT0_OTHER_REQUIREMENTS))
(assert (! (not patient_has_diagnosis_of_polyarteritis_nodosa_now) :named REQ4_COMPONENT0_OTHER_REQUIREMENTS))
(assert (! (not patient_has_diagnosis_of_cogan_syndrome_now) :named REQ5_COMPONENT0_OTHER_REQUIREMENTS))
(assert (! (not patient_has_diagnosis_of_behcet_syndrome_now) :named REQ6_COMPONENT0_OTHER_REQUIREMENTS))
(assert (! (not patient_has_diagnosis_of_sarcoidosis_now) :named REQ7_COMPONENT0_OTHER_REQUIREMENTS))
(assert (! (not patient_has_diagnosis_of_mucocutaneous_lymph_node_syndrome_now) :named REQ8_COMPONENT0_OTHER_REQUIREMENTS))
(assert (! (not (or patient_has_diagnosis_of_tuberculosis_now patient_has_diagnosis_of_atypical_mycobacterial_infection_now)) :named REQ9_COMPONENT0_OTHER_REQUIREMENTS))
(assert (! (not patient_has_diagnosis_of_deep_mycosis_now) :named REQ10_COMPONENT0_OTHER_REQUIREMENTS))
(assert (! (not (or patient_has_diagnosis_of_lymphoma_now patient_has_diagnosis_of_lymphomatoid_granulomatosis_now patient_has_diagnosis_of_malignant_neoplastic_disease_now@@mimics_anca_associated_vasculitis)) :named REQ11_COMPONENT0_OTHER_REQUIREMENTS))
(assert (! (not patient_has_diagnosis_of_cryoglobulinemic_vasculitis_now) :named REQ12_COMPONENT0_OTHER_REQUIREMENTS))
(assert (! (not patient_has_diagnosis_of_systemic_lupus_erythematosus_now) :named REQ13_COMPONENT0_OTHER_REQUIREMENTS))
(assert (! (not patient_has_diagnosis_of_rheumatoid_arthritis_now) :named REQ14_COMPONENT0_OTHER_REQUIREMENTS))
(assert (! (not (or patient_has_diagnosis_of_mixed_connective_tissue_disease_now patient_has_diagnosis_of_overlap_autoimmune_syndrome_now)) :named REQ15_COMPONENT0_OTHER_REQUIREMENTS))
