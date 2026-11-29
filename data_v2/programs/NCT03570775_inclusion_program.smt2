;; ===================== QUALIFIER LINKER =====================
;; Rule: add (qualifier => stem) only when BOTH are Bool; remove (stem => qualifier); drop ill-typed implications.
;; Added_aux=0 Removed_reverse=0 Removed_illtyped=0 Skipped_nonbool_pairs=0
;; =============================================================

;; Declarations/definitions (original + any auto-added Bool stems)
(declare-const patient_has_finding_of_neonatal_hyperbilirubinemia_requiring_phototherapy_now Bool)
(declare-const patient_birth_weight_value_recorded_withunit_grams Real)

;; Other kept assertions
(assert (! patient_has_finding_of_neonatal_hyperbilirubinemia_requiring_phototherapy_now :named REQ0_COMPONENT0_PRESCREEN_NOTES_MUST_COMPLETELY_SUFFICE))
(assert (! (> patient_birth_weight_value_recorded_withunit_grams 2000.0) :named REQ1_COMPONENT0_OTHER_REQUIREMENTS))
