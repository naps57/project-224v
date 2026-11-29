;; ===================== QUALIFIER LINKER =====================
;; Rule: add (qualifier => stem) only when BOTH are Bool; remove (stem => qualifier); drop ill-typed implications.
;; Added_aux=1 Removed_reverse=0 Removed_illtyped=0 Skipped_nonbool_pairs=0
;; =============================================================

;; Declarations/definitions (original + any auto-added Bool stems)
(declare-const patient_has_diagnosis_of_atypical_hemolytic_uremic_syndrome_now Bool)
(declare-const patient_body_weight_value_recorded_now_withunit_kg Real)
(declare-const patient_is_taking_concomitant_immunosuppressive_therapy_now Bool)
(declare-const patient_is_taking_concomitant_immunosuppressive_therapy_now@@stable_for_28_days Bool)
(declare-const patient_has_undergone_transplantation_of_kidney_inthehistory Bool)
(declare-const patient_has_finding_of_complement_mediated_ahus_before_kidney_transplant_inthehistory Bool)
(declare-const patient_has_undergone_eculizumab_or_ravulizumab_therapy_inthehistory Bool)
(declare-const patient_has_finding_of_response_to_c5_inhibitor_now Bool)

;; AUTO auxiliary (qualifier => stem) links [Bool→Bool]
(assert (! (=> patient_is_taking_concomitant_immunosuppressive_therapy_now@@stable_for_28_days patient_is_taking_concomitant_immunosuppressive_therapy_now) :named AUTO_AUXILIARY_QUAL_IMPLIES_STEM_0))

;; Other kept assertions
(assert (! (>= patient_body_weight_value_recorded_now_withunit_kg 40.0) :named REQ0_COMPONENT0_OTHER_REQUIREMENTS))
(assert (! (=> patient_is_taking_concomitant_immunosuppressive_therapy_now patient_is_taking_concomitant_immunosuppressive_therapy_now@@stable_for_28_days) :named REQ3_COMPONENT0_OTHER_REQUIREMENTS))
(assert (! (=> patient_has_undergone_transplantation_of_kidney_inthehistory patient_has_finding_of_complement_mediated_ahus_before_kidney_transplant_inthehistory) :named REQ6_COMPONENT0_OTHER_REQUIREMENTS))
(assert (! patient_has_diagnosis_of_atypical_hemolytic_uremic_syndrome_now :named REQ7_COMPONENT0_PRESCREEN_NOTES_MUST_COMPLETELY_SUFFICE))
(assert (! patient_has_undergone_eculizumab_or_ravulizumab_therapy_inthehistory :named REQ7_COMPONENT1_PRESCREEN_NOTES_MUST_COMPLETELY_SUFFICE))
(assert (! patient_has_finding_of_response_to_c5_inhibitor_now :named REQ8_COMPONENT0_OTHER_REQUIREMENTS))
