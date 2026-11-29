;; ===================== QUALIFIER LINKER =====================
;; Rule: add (qualifier => stem) only when BOTH are Bool; remove (stem => qualifier); drop ill-typed implications.
;; Added_aux=0 Removed_reverse=0 Removed_illtyped=0 Skipped_nonbool_pairs=0
;; =============================================================

;; Declarations/definitions (original + any auto-added Bool stems)
(declare-const patient_has_diagnosis_of_infection_of_central_nervous_system_now Bool)
(declare-const patient_has_diagnosis_of_neoplasm_of_central_nervous_system_now Bool)

;; Other kept assertions
(assert (! (not patient_has_diagnosis_of_infection_of_central_nervous_system_now) :named REQ0_COMPONENT0_OTHER_REQUIREMENTS))
(assert (! (not patient_has_diagnosis_of_neoplasm_of_central_nervous_system_now) :named REQ1_COMPONENT0_OTHER_REQUIREMENTS))
