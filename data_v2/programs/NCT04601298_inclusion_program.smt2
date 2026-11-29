;; ===================== QUALIFIER LINKER =====================
;; Rule: add (qualifier => stem) only when BOTH are Bool; remove (stem => qualifier); drop ill-typed implications.
;; Added_aux=1 Removed_reverse=0 Removed_illtyped=0 Skipped_nonbool_pairs=0
;; =============================================================

;; Declarations/definitions (original + any auto-added Bool stems)
(declare-const patient_has_finding_of_bethesda_category_iii_thyroid_cytology_inthehistory Bool)
(declare-const patient_has_diagnosis_of_malignant_neoplasm_of_thyroid_gland_now@@pathologically_confirmed_after_surgery Bool)
(declare-const patient_has_diagnosis_of_malignant_neoplasm_of_thyroid_gland_now Bool)

;; AUTO auxiliary (qualifier => stem) links [Bool→Bool]
(assert (! (=> patient_has_diagnosis_of_malignant_neoplasm_of_thyroid_gland_now@@pathologically_confirmed_after_surgery patient_has_diagnosis_of_malignant_neoplasm_of_thyroid_gland_now) :named AUTO_AUXILIARY_QUAL_IMPLIES_STEM_0))

;; Other kept assertions
(assert (! patient_has_finding_of_bethesda_category_iii_thyroid_cytology_inthehistory :named REQ0_COMPONENT0_OTHER_REQUIREMENTS))
(assert (! patient_has_diagnosis_of_malignant_neoplasm_of_thyroid_gland_now@@pathologically_confirmed_after_surgery :named REQ0_COMPONENT1_PRESCREEN_NOTES_MUST_COMPLETELY_SUFFICE))
