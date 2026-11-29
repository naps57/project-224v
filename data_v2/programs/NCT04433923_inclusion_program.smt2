;; ===================== QUALIFIER LINKER =====================
;; Rule: add (qualifier => stem) only when BOTH are Bool; remove (stem => qualifier); drop ill-typed implications.
;; Added_aux=0 Removed_reverse=0 Removed_illtyped=0 Skipped_nonbool_pairs=0
;; =============================================================

;; Declarations/definitions (original + any auto-added Bool stems)
(declare-const patient_is_full_term_infant_appropriate_for_gestational_age_now Bool)
(declare-const patient_has_finding_of_pathological_unconjugated_hyperbilirubinemia_requiring_phototherapy_now Bool)

;; Other kept assertions
(assert (! patient_is_full_term_infant_appropriate_for_gestational_age_now :named REQ0_COMPONENT0_OTHER_REQUIREMENTS))
(assert (! patient_has_finding_of_pathological_unconjugated_hyperbilirubinemia_requiring_phototherapy_now :named REQ0_COMPONENT1_PRESCREEN_NOTES_MUST_COMPLETELY_SUFFICE))
