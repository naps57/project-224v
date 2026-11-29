;; ===================== QUALIFIER LINKER =====================
;; Rule: add (qualifier => stem) only when BOTH are Bool; remove (stem => qualifier); drop ill-typed implications.
;; Added_aux=1 Removed_reverse=0 Removed_illtyped=0 Skipped_nonbool_pairs=0
;; =============================================================

;; Declarations/definitions (original + any auto-added Bool stems)
(declare-const patient_has_diagnosis_of_parkinson_disease_now Bool)
(declare-const patient_parkinson_disease_duration_value_recorded_now_withunit_years Real)
(declare-const patient_hoehn_and_yahr_stage_value_recorded_now Real)
(declare-const patient_age_value_recorded_now_in_years Real)
(declare-const patient_mini_mental_state_examination_score_value_recorded_now Real)
(declare-const patient_updrs_part_iii_motor_score_value_recorded_now Real)
(declare-const patient_is_taking_anticholinergic_mao_b_inhibitor_or_nmda_antagonist_now Bool)
(declare-const patient_is_taking_anticholinergic_mao_b_inhibitor_or_nmda_antagonist_now@@stable_dose_for_28_days Bool)

;; AUTO auxiliary (qualifier => stem) links [Bool→Bool]
(assert (! (=> patient_is_taking_anticholinergic_mao_b_inhibitor_or_nmda_antagonist_now@@stable_dose_for_28_days patient_is_taking_anticholinergic_mao_b_inhibitor_or_nmda_antagonist_now) :named AUTO_AUXILIARY_QUAL_IMPLIES_STEM_0))

;; Other kept assertions
(assert (! patient_has_diagnosis_of_parkinson_disease_now :named REQ2_COMPONENT0_PRESCREEN_NOTES_MUST_COMPLETELY_SUFFICE))
(assert (! (<= patient_parkinson_disease_duration_value_recorded_now_withunit_years 5.0) :named REQ2_COMPONENT1_OTHER_REQUIREMENTS))
(assert (! (<= patient_hoehn_and_yahr_stage_value_recorded_now 3.0) :named REQ3_COMPONENT0_OTHER_REQUIREMENTS))
(assert (! (>= patient_age_value_recorded_now_in_years 30.0) :named REQ4_COMPONENT0_OTHER_REQUIREMENTS))
(assert (! (>= patient_mini_mental_state_examination_score_value_recorded_now 25.0) :named REQ5_COMPONENT0_OTHER_REQUIREMENTS))
(assert (! (>= patient_updrs_part_iii_motor_score_value_recorded_now 10.0) :named REQ6_COMPONENT0_OTHER_REQUIREMENTS))
(assert (! (=> patient_is_taking_anticholinergic_mao_b_inhibitor_or_nmda_antagonist_now patient_is_taking_anticholinergic_mao_b_inhibitor_or_nmda_antagonist_now@@stable_dose_for_28_days) :named REQ7_COMPONENT0_OTHER_REQUIREMENTS))
