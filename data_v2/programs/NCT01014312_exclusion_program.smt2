;; ===================== QUALIFIER LINKER =====================
;; Rule: add (qualifier => stem) only when BOTH are Bool; remove (stem => qualifier); drop ill-typed implications.
;; Added_aux=1 Removed_reverse=0 Removed_illtyped=0 Skipped_nonbool_pairs=0
;; =============================================================

;; Declarations/definitions (original + any auto-added Bool stems)
(declare-const patient_has_diagnosis_of_psychotic_depression_now Bool)
(declare-const patient_has_finding_of_suicidal_ideation_now@@active Bool)
(declare-const patient_has_diagnosis_of_antisocial_personality_disorder_now Bool)
(declare-const patient_mini_mental_state_examination_score_value_recorded_now Real)
(declare-const patient_has_diagnosis_of_dementia_now Bool)
(declare-const patient_is_receiving_specialist_psychiatric_care_now Bool)
(declare-const patient_has_finding_of_acute_or_severe_medical_illness_inthepast3months Bool)
(declare-const patient_is_taking_depression_inducing_drug_now Bool)
(declare-const patient_has_finding_of_suicidal_ideation_now Bool)

;; AUTO auxiliary (qualifier => stem) links [Bool→Bool]
(assert (! (=> patient_has_finding_of_suicidal_ideation_now@@active patient_has_finding_of_suicidal_ideation_now) :named AUTO_AUXILIARY_QUAL_IMPLIES_STEM_0))

;; Other kept assertions
(assert (! (not patient_has_diagnosis_of_psychotic_depression_now) :named REQ0_COMPONENT0_OTHER_REQUIREMENTS))
(assert (! (not patient_has_finding_of_suicidal_ideation_now@@active) :named REQ1_COMPONENT0_OTHER_REQUIREMENTS))
(assert (! (not patient_has_diagnosis_of_antisocial_personality_disorder_now) :named REQ2_COMPONENT0_OTHER_REQUIREMENTS))
(assert (! (not (< patient_mini_mental_state_examination_score_value_recorded_now 24.0)) :named REQ3_COMPONENT0_OTHER_REQUIREMENTS))
(assert (! (not patient_has_diagnosis_of_dementia_now) :named REQ3_COMPONENT1_OTHER_REQUIREMENTS))
(assert (! (not patient_is_receiving_specialist_psychiatric_care_now) :named REQ4_COMPONENT0_OTHER_REQUIREMENTS))
(assert (! (not patient_has_finding_of_acute_or_severe_medical_illness_inthepast3months) :named REQ5_COMPONENT0_OTHER_REQUIREMENTS))
(assert (! (not patient_is_taking_depression_inducing_drug_now) :named REQ5_COMPONENT1_OTHER_REQUIREMENTS))
