;; ===================== QUALIFIER LINKER =====================
;; Rule: add (qualifier => stem) only when BOTH are Bool; remove (stem => qualifier); drop ill-typed implications.
;; Added_aux=0 Removed_reverse=0 Removed_illtyped=0 Skipped_nonbool_pairs=0
;; =============================================================

;; Declarations/definitions (original + any auto-added Bool stems)
(declare-const patient_is_undergoing_laparoscopic_gastric_bypass_now Bool)
(declare-const patient_is_included_in_scandinavian_obesity_surgery_registry_now Bool)

;; Other kept assertions
(assert (! patient_is_undergoing_laparoscopic_gastric_bypass_now :named REQ0_COMPONENT0_PRESCREEN_NOTES_MUST_COMPLETELY_SUFFICE))
(assert (! patient_is_included_in_scandinavian_obesity_surgery_registry_now :named REQ0_COMPONENT1_OTHER_REQUIREMENTS))
