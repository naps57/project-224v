;; ===================== QUALIFIER LINKER =====================
;; Rule: add (qualifier => stem) only when BOTH are Bool; remove (stem => qualifier); drop ill-typed implications.
;; Added_aux=1 Removed_reverse=0 Removed_illtyped=0 Skipped_nonbool_pairs=0
;; =============================================================

;; Declarations/definitions (original + any auto-added Bool stems)
(declare-const patient_has_finding_of_atypical_parkinsonism_inthehistory Bool)
(declare-const patient_has_finding_of_secondary_parkinsonism_inthehistory Bool)
(declare-const patient_has_finding_of_dyskinesia_inthehistory Bool)
(declare-const patient_is_exposed_to_entacapone_inthehistory Bool)
(declare-const patient_is_exposed_to_tolcapone_inthehistory Bool)
(declare-const patient_has_diagnosis_of_parkinson_disease_now@@unstable_requiring_levodopa_regimen Bool)
(declare-const patient_is_taking_levodopa_decarboxylase_inhibitor_controlled_or_extended_release_now Bool)
(declare-const patient_has_diagnosis_of_parkinson_disease_now Bool)

;; AUTO auxiliary (qualifier => stem) links [Bool→Bool]
(assert (! (=> patient_has_diagnosis_of_parkinson_disease_now@@unstable_requiring_levodopa_regimen patient_has_diagnosis_of_parkinson_disease_now) :named AUTO_AUXILIARY_QUAL_IMPLIES_STEM_0))

;; Other kept assertions
(assert (! (not (or patient_has_finding_of_atypical_parkinsonism_inthehistory patient_has_finding_of_secondary_parkinsonism_inthehistory)) :named REQ0_COMPONENT0_OTHER_REQUIREMENTS))
(assert (! (not patient_has_finding_of_dyskinesia_inthehistory) :named REQ1_COMPONENT0_OTHER_REQUIREMENTS))
(assert (! (not (or patient_is_exposed_to_entacapone_inthehistory patient_is_exposed_to_tolcapone_inthehistory)) :named REQ2_COMPONENT0_OTHER_REQUIREMENTS))
(assert (! (not patient_has_diagnosis_of_parkinson_disease_now@@unstable_requiring_levodopa_regimen) :named REQ3_COMPONENT0_OTHER_REQUIREMENTS))
(assert (! (not patient_is_taking_levodopa_decarboxylase_inhibitor_controlled_or_extended_release_now) :named REQ4_COMPONENT0_OTHER_REQUIREMENTS))
