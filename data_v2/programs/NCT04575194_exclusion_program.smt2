;; ===================== QUALIFIER LINKER =====================
;; Rule: add (qualifier => stem) only when BOTH are Bool; remove (stem => qualifier); drop ill-typed implications.
;; Added_aux=1 Removed_reverse=0 Removed_illtyped=0 Skipped_nonbool_pairs=0
;; =============================================================

;; Declarations/definitions (original + any auto-added Bool stems)
(declare-const patient_has_contraindication_to_liraglutide_or_naltrexone_bupropion_now Bool)
(declare-const patient_has_undergone_bariatric_surgery_inthehistory Bool)
(declare-const patient_has_diagnosis_of_type_2_diabetes_mellitus_now Bool)
(declare-const patient_has_diagnosis_of_malignant_neoplastic_disease_now@@active Bool)
(declare-const patient_is_taking_weight_affecting_medication_now Bool)
(declare-const patient_has_diagnosis_of_malignant_neoplastic_disease_now Bool)

;; AUTO auxiliary (qualifier => stem) links [Bool→Bool]
(assert (! (=> patient_has_diagnosis_of_malignant_neoplastic_disease_now@@active patient_has_diagnosis_of_malignant_neoplastic_disease_now) :named AUTO_AUXILIARY_QUAL_IMPLIES_STEM_0))

;; Other kept assertions
(assert (! (not patient_has_contraindication_to_liraglutide_or_naltrexone_bupropion_now) :named REQ0_COMPONENT0_OTHER_REQUIREMENTS))
(assert (! (not patient_has_undergone_bariatric_surgery_inthehistory) :named REQ1_COMPONENT0_OTHER_REQUIREMENTS))
(assert (! (not patient_has_diagnosis_of_type_2_diabetes_mellitus_now) :named REQ2_COMPONENT0_OTHER_REQUIREMENTS))
(assert (! (not patient_has_diagnosis_of_malignant_neoplastic_disease_now@@active) :named REQ3_COMPONENT0_OTHER_REQUIREMENTS))
(assert (! (not patient_is_taking_weight_affecting_medication_now) :named REQ4_COMPONENT0_OTHER_REQUIREMENTS))
