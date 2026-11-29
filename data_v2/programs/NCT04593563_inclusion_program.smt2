;; ===================== QUALIFIER LINKER =====================
;; Rule: add (qualifier => stem) only when BOTH are Bool; remove (stem => qualifier); drop ill-typed implications.
;; Added_aux=1 Removed_reverse=0 Removed_illtyped=0 Skipped_nonbool_pairs=0
;; =============================================================

;; Declarations/definitions (original + any auto-added Bool stems)
(declare-const patient_age_value_recorded_now_in_years Real)
(declare-const patient_has_diagnosis_of_major_depressive_disorder_now Bool)
(declare-const patient_has_diagnosis_of_major_depressive_disorder_now@@single_episode Bool)
(declare-const patient_major_depressive_episode_duration_value_recorded_now_withunit_months Real)
(declare-const patient_has_diagnosis_of_malignant_neoplastic_disease_now Bool)
(declare-const patient_hamilton_depression_rating_scale_17_score_value_recorded_now Real)
(declare-const patient_is_taking_antidepressant_antipsychotic_or_medical_cannabis_now Bool)
(declare-const patient_is_able_to_complete_assessments_and_visits_now Bool)
(declare-const patient_has_capacity_to_consent_now Bool)

;; AUTO auxiliary (qualifier => stem) links [Bool→Bool]
(assert (! (=> patient_has_diagnosis_of_major_depressive_disorder_now@@single_episode patient_has_diagnosis_of_major_depressive_disorder_now) :named AUTO_AUXILIARY_QUAL_IMPLIES_STEM_0))

;; Other kept assertions
(assert (! (>= patient_age_value_recorded_now_in_years 18.0) :named REQ1_COMPONENT0_OTHER_REQUIREMENTS))
(assert (! patient_has_diagnosis_of_major_depressive_disorder_now :named REQ2_COMPONENT0_PRESCREEN_NOTES_MUST_COMPLETELY_SUFFICE))
(assert (! (=> patient_has_diagnosis_of_major_depressive_disorder_now@@single_episode (>= patient_major_depressive_episode_duration_value_recorded_now_withunit_months 3.0)) :named REQ2_COMPONENT1_OTHER_REQUIREMENTS))
(assert (! patient_has_diagnosis_of_malignant_neoplastic_disease_now :named REQ3_COMPONENT0_PRESCREEN_NOTES_MUST_COMPLETELY_SUFFICE))
(assert (! (>= patient_hamilton_depression_rating_scale_17_score_value_recorded_now 18.0) :named REQ4_COMPONENT0_OTHER_REQUIREMENTS))
(assert (! (not patient_is_taking_antidepressant_antipsychotic_or_medical_cannabis_now) :named REQ5_COMPONENT0_OTHER_REQUIREMENTS))
(assert (! patient_is_able_to_complete_assessments_and_visits_now :named REQ6_COMPONENT0_OTHER_REQUIREMENTS))
(assert (! patient_has_capacity_to_consent_now :named REQ7_COMPONENT0_OTHER_REQUIREMENTS))
