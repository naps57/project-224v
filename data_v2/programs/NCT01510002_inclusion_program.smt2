;; ===================== QUALIFIER LINKER =====================
;; Rule: add (qualifier => stem) only when BOTH are Bool; remove (stem => qualifier); drop ill-typed implications.
;; Added_aux=1 Removed_reverse=0 Removed_illtyped=0 Skipped_nonbool_pairs=0
;; =============================================================

;; Declarations/definitions (original + any auto-added Bool stems)
(declare-const patient_has_diagnosis_of_papillary_thyroid_carcinoma_now@@pathologically_confirmed Bool)
(declare-const patient_has_finding_of_negative_cervical_lymph_nodes_now Bool)
(declare-const patient_has_diagnosis_of_papillary_thyroid_carcinoma_now Bool)

;; AUTO auxiliary (qualifier => stem) links [Bool→Bool]
(assert (! (=> patient_has_diagnosis_of_papillary_thyroid_carcinoma_now@@pathologically_confirmed patient_has_diagnosis_of_papillary_thyroid_carcinoma_now) :named AUTO_AUXILIARY_QUAL_IMPLIES_STEM_0))

;; Other kept assertions
(assert (! patient_has_diagnosis_of_papillary_thyroid_carcinoma_now@@pathologically_confirmed :named REQ0_COMPONENT0_PRESCREEN_NOTES_MUST_COMPLETELY_SUFFICE))
(assert (! patient_has_finding_of_negative_cervical_lymph_nodes_now :named REQ1_COMPONENT0_OTHER_REQUIREMENTS))
