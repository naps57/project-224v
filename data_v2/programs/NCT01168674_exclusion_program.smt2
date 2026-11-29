;; ===================== QUALIFIER LINKER =====================
;; Rule: add (qualifier => stem) only when BOTH are Bool; remove (stem => qualifier); drop ill-typed implications.
;; Added_aux=0 Removed_reverse=0 Removed_illtyped=0 Skipped_nonbool_pairs=0
;; =============================================================

;; Declarations/definitions (original + any auto-added Bool stems)
(declare-const patient_has_diagnosis_of_bipolar_depression_now Bool)
(declare-const patient_has_finding_of_sensitivity_or_nonresponse_to_ziprasidone_inthehistory Bool)
(declare-const patient_is_taking_ziprasidone_inthepast3months Bool)
(declare-const patient_has_finding_of_substance_abuse_or_dependence_inthepast3months Bool)
(declare-const patient_has_diagnosis_of_psychotic_disorder_now Bool)
(declare-const patient_madrs_suicide_item_score_value_recorded_now Real)
(declare-const patient_is_medically_unstable_now Bool)
(declare-const patient_lacks_capacity_to_provide_informed_consent_now Bool)
(declare-const patient_has_diagnosis_of_cardiac_arrhythmia_inthehistory Bool)

;; Other kept assertions
(assert (! (not patient_has_diagnosis_of_bipolar_depression_now) :named REQ0_COMPONENT0_OTHER_REQUIREMENTS))
(assert (! (not (or patient_has_finding_of_sensitivity_or_nonresponse_to_ziprasidone_inthehistory patient_is_taking_ziprasidone_inthepast3months)) :named REQ1_COMPONENT0_OTHER_REQUIREMENTS))
(assert (! (not patient_has_finding_of_substance_abuse_or_dependence_inthepast3months) :named REQ2_COMPONENT0_OTHER_REQUIREMENTS))
(assert (! (not patient_has_diagnosis_of_psychotic_disorder_now) :named REQ3_COMPONENT0_OTHER_REQUIREMENTS))
(assert (! (not (>= patient_madrs_suicide_item_score_value_recorded_now 3.0)) :named REQ4_COMPONENT0_OTHER_REQUIREMENTS))
(assert (! (not patient_is_medically_unstable_now) :named REQ5_COMPONENT0_OTHER_REQUIREMENTS))
(assert (! (not patient_lacks_capacity_to_provide_informed_consent_now) :named REQ6_COMPONENT0_OTHER_REQUIREMENTS))
(assert (! (not patient_has_diagnosis_of_cardiac_arrhythmia_inthehistory) :named REQ7_COMPONENT0_OTHER_REQUIREMENTS))
