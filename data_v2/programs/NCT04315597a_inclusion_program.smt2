;; ===================== QUALIFIER LINKER =====================
;; Rule: add (qualifier => stem) only when BOTH are Bool; remove (stem => qualifier); drop ill-typed implications.
;; Added_aux=0 Removed_reverse=0 Removed_illtyped=0 Skipped_nonbool_pairs=0
;; =============================================================

;; Declarations/definitions (original + any auto-added Bool stems)
(declare-const patient_age_value_recorded_now_in_years Real)
(declare-const patient_has_diagnosis_of_recurrent_major_depression_moderate_episode_now Bool)
(declare-const patient_number_of_depressive_symptoms_persisting_2_weeks_value_recorded_now Int)
(declare-const patient_has_finding_of_depressed_mood_now Bool)
(declare-const patient_has_finding_of_loss_of_interest_or_pleasure_now Bool)
(declare-const patient_has_finding_of_significant_weight_change_now Bool)
(declare-const patient_has_finding_of_sleep_disturbance_now Bool)
(declare-const patient_has_finding_of_psychomotor_agitation_or_retardation_now Bool)
(declare-const patient_has_finding_of_excessive_guilt_or_worthlessness_now Bool)
(declare-const patient_has_finding_of_diminished_ability_to_think_or_decide_now Bool)
(declare-const patient_has_finding_of_fatigue_now Bool)
(declare-const patient_has_finding_of_suicidal_thoughts_or_actions_now Bool)

;; Existing auxiliary assertions
(assert (! (= patient_number_of_depressive_symptoms_persisting_2_weeks_value_recorded_now (+ (ite patient_has_finding_of_depressed_mood_now 1 0) (ite patient_has_finding_of_loss_of_interest_or_pleasure_now 1 0) (ite patient_has_finding_of_significant_weight_change_now 1 0) (ite patient_has_finding_of_sleep_disturbance_now 1 0) (ite patient_has_finding_of_psychomotor_agitation_or_retardation_now 1 0) (ite patient_has_finding_of_excessive_guilt_or_worthlessness_now 1 0) (ite patient_has_finding_of_diminished_ability_to_think_or_decide_now 1 0) (ite patient_has_finding_of_fatigue_now 1 0) (ite patient_has_finding_of_suicidal_thoughts_or_actions_now 1 0))) :named REQ3_AUXILIARY0))

;; Other kept assertions
(assert (! true :named REQ0_COMPONENT0_OTHER_REQUIREMENTS))
(assert (! (and (>= patient_age_value_recorded_now_in_years 18.0) (<= patient_age_value_recorded_now_in_years 70.0)) :named REQ1_COMPONENT0_OTHER_REQUIREMENTS))
(assert (! patient_has_diagnosis_of_recurrent_major_depression_moderate_episode_now :named REQ2_COMPONENT0_PRESCREEN_NOTES_MUST_COMPLETELY_SUFFICE))
(assert (! (>= patient_number_of_depressive_symptoms_persisting_2_weeks_value_recorded_now 5) :named REQ3_COMPONENT0_OTHER_REQUIREMENTS))
(assert (! (or patient_has_finding_of_depressed_mood_now patient_has_finding_of_loss_of_interest_or_pleasure_now) :named REQ3_COMPONENT1_OTHER_REQUIREMENTS))
(assert (! true :named REQ4_COMPONENT0_OTHER_REQUIREMENTS))
(assert (! true :named REQ5_COMPONENT0_OTHER_REQUIREMENTS))
(assert (! true :named REQ6_COMPONENT0_OTHER_REQUIREMENTS))
(assert (! true :named REQ7_COMPONENT0_OTHER_REQUIREMENTS))
(assert (! true :named REQ8_COMPONENT0_OTHER_REQUIREMENTS))
(assert (! true :named REQ9_COMPONENT0_OTHER_REQUIREMENTS))
(assert (! true :named REQ10_COMPONENT0_OTHER_REQUIREMENTS))
(assert (! true :named REQ11_COMPONENT0_OTHER_REQUIREMENTS))
(assert (! true :named REQ12_COMPONENT0_OTHER_REQUIREMENTS))
