;; ===================== QUALIFIER LINKER =====================
;; Rule: add (qualifier => stem) only when BOTH are Bool; remove (stem => qualifier); drop ill-typed implications.
;; Added_aux=1 Removed_reverse=0 Removed_illtyped=0 Skipped_nonbool_pairs=0
;; =============================================================

;; Declarations/definitions (original + any auto-added Bool stems)
(declare-const patient_has_suitably_matched_related_or_unrelated_donor_now Bool)
(declare-const patient_has_finding_of_relapse_within_6_months_of_autologous_transplant_inthehistory Bool)
(declare-const patient_has_finding_of_infectious_disease_now@@uncontrolled Bool)
(declare-const patient_has_undergone_allogeneic_hematopoietic_cell_transplant_inthehistory Bool)
(declare-const patient_has_diagnosis_of_primary_myelofibrosis_or_severe_marrow_fibrosis_inthehistory Bool)
(declare-const patient_has_planned_prophylactic_donor_lymphocyte_infusion_now Bool)
(declare-const patient_has_finding_of_anti_donor_hla_antibodies_now Bool)
(declare-const patient_has_finding_of_infectious_disease_now Bool)

;; AUTO auxiliary (qualifier => stem) links [Bool→Bool]
(assert (! (=> patient_has_finding_of_infectious_disease_now@@uncontrolled patient_has_finding_of_infectious_disease_now) :named AUTO_AUXILIARY_QUAL_IMPLIES_STEM_0))

;; Other kept assertions
(assert (! (not patient_has_suitably_matched_related_or_unrelated_donor_now) :named REQ0_COMPONENT0_OTHER_REQUIREMENTS))
(assert (! (not patient_has_finding_of_relapse_within_6_months_of_autologous_transplant_inthehistory) :named REQ1_COMPONENT0_OTHER_REQUIREMENTS))
(assert (! (not patient_has_finding_of_infectious_disease_now@@uncontrolled) :named REQ2_COMPONENT0_OTHER_REQUIREMENTS))
(assert (! (not patient_has_undergone_allogeneic_hematopoietic_cell_transplant_inthehistory) :named REQ3_COMPONENT0_OTHER_REQUIREMENTS))
(assert (! (not patient_has_diagnosis_of_primary_myelofibrosis_or_severe_marrow_fibrosis_inthehistory) :named REQ4_COMPONENT0_OTHER_REQUIREMENTS))
(assert (! (not patient_has_planned_prophylactic_donor_lymphocyte_infusion_now) :named REQ5_COMPONENT0_OTHER_REQUIREMENTS))
(assert (! (not patient_has_finding_of_anti_donor_hla_antibodies_now) :named REQ6_COMPONENT0_OTHER_REQUIREMENTS))
(assert (! true :named REQ7_COMPONENT0_OTHER_REQUIREMENTS))
