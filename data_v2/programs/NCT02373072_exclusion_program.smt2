;; ===================== QUALIFIER LINKER =====================
;; Rule: add (qualifier => stem) only when BOTH are Bool; remove (stem => qualifier); drop ill-typed implications.
;; Added_aux=0 Removed_reverse=0 Removed_illtyped=0 Skipped_nonbool_pairs=0
;; =============================================================

;; Declarations/definitions (original + any auto-added Bool stems)
(declare-const patient_has_finding_of_troublesome_dyskinesia_inthehistory Bool)
(declare-const patient_has_undergone_surgical_intervention_for_parkinson_disease_inthehistory Bool)

;; Other kept assertions
(assert (! (not patient_has_finding_of_troublesome_dyskinesia_inthehistory) :named REQ0_COMPONENT0_OTHER_REQUIREMENTS))
(assert (! (not patient_has_undergone_surgical_intervention_for_parkinson_disease_inthehistory) :named REQ1_COMPONENT0_OTHER_REQUIREMENTS))
