;; ===================== QUALIFIER LINKER =====================
;; Rule: add (qualifier => stem) only when BOTH are Bool; remove (stem => qualifier); drop ill-typed implications.
;; Added_aux=0 Removed_reverse=0 Removed_illtyped=0 Skipped_nonbool_pairs=0
;; =============================================================

;; Declarations/definitions (original + any auto-added Bool stems)
(declare-const patient_is_preterm_infant_now Bool)
(declare-const patient_has_finding_of_congenital_malformation_now Bool)
(declare-const patient_has_finding_of_conjugated_hyperbilirubinemia_now Bool)
(declare-const patient_is_small_for_gestational_age_now Bool)
(declare-const patient_requires_exchange_transfusion_now Bool)
(declare-const patient_has_finding_of_skin_abrasion_or_infection_now Bool)

;; Other kept assertions
(assert (! (not patient_is_preterm_infant_now) :named REQ0_COMPONENT0_OTHER_REQUIREMENTS))
(assert (! (not patient_has_finding_of_congenital_malformation_now) :named REQ0_COMPONENT1_OTHER_REQUIREMENTS))
(assert (! (not patient_has_finding_of_conjugated_hyperbilirubinemia_now) :named REQ0_COMPONENT2_OTHER_REQUIREMENTS))
(assert (! (not patient_is_small_for_gestational_age_now) :named REQ0_COMPONENT3_OTHER_REQUIREMENTS))
(assert (! (not patient_requires_exchange_transfusion_now) :named REQ0_COMPONENT4_OTHER_REQUIREMENTS))
(assert (! (not patient_has_finding_of_skin_abrasion_or_infection_now) :named REQ0_COMPONENT5_OTHER_REQUIREMENTS))
