;; ===================== QUALIFIER LINKER =====================
;; Rule: add (qualifier => stem) only when BOTH are Bool; remove (stem => qualifier); drop ill-typed implications.
;; Added_aux=1 Removed_reverse=0 Removed_illtyped=0 Skipped_nonbool_pairs=0
;; =============================================================

;; Declarations/definitions (original + any auto-added Bool stems)
(declare-const patient_has_diagnosis_of_parkinson_disease_now@@bilateral_symptoms Bool)
(declare-const patient_hoehn_and_yahr_stage_value_recorded_now Real)
(declare-const patient_updrs_iii_improvement_off_to_on_medication_value_recorded_now_withunit_percent Real)
(declare-const patient_has_finding_of_motor_complications_of_medication_or_refractory_tremor_now Bool)
(declare-const patient_is_on_stable_medication_doses_now Bool)
(declare-const patient_is_taking_carbidopa_levodopa_and_dopamine_agonist_at_maximal_tolerated_doses_now Bool)
(declare-const patient_age_value_recorded_now_in_years Real)
(declare-const patient_has_diagnosis_of_parkinson_disease_now Bool)

;; AUTO auxiliary (qualifier => stem) links [Bool→Bool]
(assert (! (=> patient_has_diagnosis_of_parkinson_disease_now@@bilateral_symptoms patient_has_diagnosis_of_parkinson_disease_now) :named AUTO_AUXILIARY_QUAL_IMPLIES_STEM_0))

;; Other kept assertions
(assert (! patient_has_diagnosis_of_parkinson_disease_now@@bilateral_symptoms :named REQ0_COMPONENT0_PRESCREEN_NOTES_MUST_COMPLETELY_SUFFICE))
(assert (! (>= patient_hoehn_and_yahr_stage_value_recorded_now 2.0) :named REQ0_COMPONENT1_OTHER_REQUIREMENTS))
(assert (! (>= patient_updrs_iii_improvement_off_to_on_medication_value_recorded_now_withunit_percent 30.0) :named REQ1_COMPONENT0_OTHER_REQUIREMENTS))
(assert (! patient_has_finding_of_motor_complications_of_medication_or_refractory_tremor_now :named REQ2_COMPONENT0_OTHER_REQUIREMENTS))
(assert (! patient_is_on_stable_medication_doses_now :named REQ3_COMPONENT0_OTHER_REQUIREMENTS))
(assert (! patient_is_taking_carbidopa_levodopa_and_dopamine_agonist_at_maximal_tolerated_doses_now :named REQ4_COMPONENT0_OTHER_REQUIREMENTS))
(assert (! (> patient_age_value_recorded_now_in_years 18.0) :named REQ6_COMPONENT0_OTHER_REQUIREMENTS))
