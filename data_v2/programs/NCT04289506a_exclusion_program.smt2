;; ===================== QUALIFIER LINKER =====================
;; Rule: add (qualifier => stem) only when BOTH are Bool; remove (stem => qualifier); drop ill-typed implications.
;; Added_aux=1 Removed_reverse=0 Removed_illtyped=0 Skipped_nonbool_pairs=0
;; =============================================================

;; Declarations/definitions (original + any auto-added Bool stems)
(declare-const patient_has_undergone_immunomodulating_therapy_inthepast6months Bool)
(declare-const patient_has_finding_of_acquired_cellular_immune_deficiency_now Bool)
(declare-const patient_has_finding_of_blood_borne_viral_infection_now Bool)
(declare-const patient_has_diagnosis_of_hematologic_malignancy_inthehistory Bool)
(declare-const patient_is_undergoing_chronic_hemodialysis_now Bool)
(declare-const patient_is_solid_organ_transplant_recipient_now Bool)
(declare-const patient_has_diagnosis_of_cirrhosis_of_liver_now@@proven Bool)
(declare-const patient_is_not_expected_to_survive_90_days_now Bool)
(declare-const patient_has_diagnosis_of_cirrhosis_of_liver_now Bool)

;; AUTO auxiliary (qualifier => stem) links [Bool→Bool]
(assert (! (=> patient_has_diagnosis_of_cirrhosis_of_liver_now@@proven patient_has_diagnosis_of_cirrhosis_of_liver_now) :named AUTO_AUXILIARY_QUAL_IMPLIES_STEM_0))

;; Other kept assertions
(assert (! (not patient_has_undergone_immunomodulating_therapy_inthepast6months) :named REQ0_COMPONENT0_OTHER_REQUIREMENTS))
(assert (! (not patient_has_finding_of_acquired_cellular_immune_deficiency_now) :named REQ0_COMPONENT1_OTHER_REQUIREMENTS))
(assert (! (not patient_has_finding_of_blood_borne_viral_infection_now) :named REQ0_COMPONENT2_OTHER_REQUIREMENTS))
(assert (! (not patient_has_diagnosis_of_hematologic_malignancy_inthehistory) :named REQ0_COMPONENT3_OTHER_REQUIREMENTS))
(assert (! (not patient_is_undergoing_chronic_hemodialysis_now) :named REQ0_COMPONENT4_OTHER_REQUIREMENTS))
(assert (! (not patient_is_solid_organ_transplant_recipient_now) :named REQ0_COMPONENT5_OTHER_REQUIREMENTS))
(assert (! (not patient_has_diagnosis_of_cirrhosis_of_liver_now@@proven) :named REQ0_COMPONENT6_OTHER_REQUIREMENTS))
(assert (! (not patient_is_not_expected_to_survive_90_days_now) :named REQ0_COMPONENT7_OTHER_REQUIREMENTS))
