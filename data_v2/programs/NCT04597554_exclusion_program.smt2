;; ===================== QUALIFIER LINKER =====================
;; Rule: add (qualifier => stem) only when BOTH are Bool; remove (stem => qualifier); drop ill-typed implications.
;; Added_aux=0 Removed_reverse=0 Removed_illtyped=0 Skipped_nonbool_pairs=0
;; =============================================================

;; Declarations/definitions (original + any auto-added Bool stems)
(declare-const patient_is_undergoing_treatment_for_heart_disease_or_cancer_now Bool)
(declare-const patient_has_finding_of_medically_complicated_condition_now Bool)
(declare-const patient_is_unable_to_provide_blood_or_24_hour_urine_sample_now Bool)
(declare-const patient_is_unable_or_unwilling_to_consent_now Bool)
(declare-const patient_has_allergy_to_cranberry_inthehistory Bool)
(declare-const patient_has_undergone_2020_21_influenza_vaccination_inthehistory Bool)

;; Other kept assertions
(assert (! (not (or patient_is_undergoing_treatment_for_heart_disease_or_cancer_now patient_has_finding_of_medically_complicated_condition_now)) :named REQ0_COMPONENT0_OTHER_REQUIREMENTS))
(assert (! (not patient_is_unable_to_provide_blood_or_24_hour_urine_sample_now) :named REQ1_COMPONENT0_OTHER_REQUIREMENTS))
(assert (! (not patient_is_unable_or_unwilling_to_consent_now) :named REQ2_COMPONENT0_OTHER_REQUIREMENTS))
(assert (! (not patient_has_allergy_to_cranberry_inthehistory) :named REQ3_COMPONENT0_OTHER_REQUIREMENTS))
(assert (! (not patient_has_undergone_2020_21_influenza_vaccination_inthehistory) :named REQ4_COMPONENT0_OTHER_REQUIREMENTS))
