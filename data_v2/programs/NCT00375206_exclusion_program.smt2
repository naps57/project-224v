;; ===================== QUALIFIER LINKER =====================
;; Rule: add (qualifier => stem) only when BOTH are Bool; remove (stem => qualifier); drop ill-typed implications.
;; Added_aux=1 Removed_reverse=0 Removed_illtyped=0 Skipped_nonbool_pairs=0
;; =============================================================

;; Declarations/definitions (original + any auto-added Bool stems)
(declare-const patient_has_finding_of_concomitant_illness_now@@significant Bool)
(declare-const patient_has_allergy_to_gold_now Bool)
(declare-const patient_has_finding_of_immunosuppression_now Bool)
(declare-const patient_has_undergone_influenza_vaccination_in_2005_or_2006 Bool)
(declare-const patient_has_finding_of_concomitant_illness_now Bool)

;; AUTO auxiliary (qualifier => stem) links [Bool→Bool]
(assert (! (=> patient_has_finding_of_concomitant_illness_now@@significant patient_has_finding_of_concomitant_illness_now) :named AUTO_AUXILIARY_QUAL_IMPLIES_STEM_0))

;; Other kept assertions
(assert (! (not patient_has_finding_of_concomitant_illness_now@@significant) :named REQ0_COMPONENT0_OTHER_REQUIREMENTS))
(assert (! (not patient_has_allergy_to_gold_now) :named REQ1_COMPONENT0_OTHER_REQUIREMENTS))
(assert (! (not patient_has_finding_of_immunosuppression_now) :named REQ2_COMPONENT0_OTHER_REQUIREMENTS))
(assert (! (not patient_has_undergone_influenza_vaccination_in_2005_or_2006) :named REQ3_COMPONENT0_OTHER_REQUIREMENTS))
