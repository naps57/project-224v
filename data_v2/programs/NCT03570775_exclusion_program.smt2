;; ===================== QUALIFIER LINKER =====================
;; Rule: add (qualifier => stem) only when BOTH are Bool; remove (stem => qualifier); drop ill-typed implications.
;; Added_aux=0 Removed_reverse=0 Removed_illtyped=0 Skipped_nonbool_pairs=0
;; =============================================================

;; Declarations/definitions (original + any auto-added Bool stems)
(declare-const patient_has_diagnosis_of_pemphigus_scalded_skin_or_burns_now Bool)
(declare-const patient_requires_transfer_to_another_institution_now Bool)

;; Other kept assertions
(assert (! (not patient_has_diagnosis_of_pemphigus_scalded_skin_or_burns_now) :named REQ0_COMPONENT0_OTHER_REQUIREMENTS))
(assert (! (not patient_requires_transfer_to_another_institution_now) :named REQ1_COMPONENT0_CAN_ALWAYS_GO_FROM_SATISFIED_TO_NOTSATISFIED))
