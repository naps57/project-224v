;; ===================== QUALIFIER LINKER =====================
;; Rule: add (qualifier => stem) only when BOTH are Bool; remove (stem => qualifier); drop ill-typed implications.
;; Added_aux=0 Removed_reverse=0 Removed_illtyped=0 Skipped_nonbool_pairs=0
;; =============================================================

;; Declarations/definitions (original + any auto-added Bool stems)
(declare-const patient_has_undergone_deep_brain_stimulation_inthehistory Bool)
(declare-const patient_is_eligible_for_deep_brain_stimulation_implantation_now Bool)

;; Other kept assertions
(assert (! (or patient_has_undergone_deep_brain_stimulation_inthehistory patient_is_eligible_for_deep_brain_stimulation_implantation_now) :named REQ0_COMPONENT0_PRESCREEN_NOTES_MUST_COMPLETELY_SUFFICE))
