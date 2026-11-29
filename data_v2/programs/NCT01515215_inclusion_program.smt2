;; ===================== QUALIFIER LINKER =====================
;; Rule: add (qualifier => stem) only when BOTH are Bool; remove (stem => qualifier); drop ill-typed implications.
;; Added_aux=1 Removed_reverse=0 Removed_illtyped=0 Skipped_nonbool_pairs=0
;; =============================================================

;; Declarations/definitions (original + any auto-added Bool stems)
(declare-const patient_has_diagnosis_of_major_depressive_disorder_now@@confirmed_by_scid Bool)
(declare-const patient_age_value_recorded_now_in_years Real)
(declare-const patient_number_of_failed_or_not_tolerated_adequate_antidepressant_trials_value_recorded_now Int)
(declare-const patient_hamilton_depression_rating_scale_17_score_value_recorded_now Real)
(declare-const patient_has_started_or_increased_psychoactive_therapy_inthepast4weeks Bool)
(declare-const patient_has_diagnosis_of_major_depressive_disorder_now Bool)

;; AUTO auxiliary (qualifier => stem) links [Bool→Bool]
(assert (! (=> patient_has_diagnosis_of_major_depressive_disorder_now@@confirmed_by_scid patient_has_diagnosis_of_major_depressive_disorder_now) :named AUTO_AUXILIARY_QUAL_IMPLIES_STEM_0))

;; Other kept assertions
(assert (! patient_has_diagnosis_of_major_depressive_disorder_now@@confirmed_by_scid :named REQ1_COMPONENT0_PRESCREEN_NOTES_MUST_COMPLETELY_SUFFICE))
(assert (! (and (>= patient_age_value_recorded_now_in_years 18.0) (<= patient_age_value_recorded_now_in_years 85.0)) :named REQ2_COMPONENT0_OTHER_REQUIREMENTS))
(assert (! (>= patient_number_of_failed_or_not_tolerated_adequate_antidepressant_trials_value_recorded_now 2) :named REQ3_COMPONENT0_OTHER_REQUIREMENTS))
(assert (! (>= patient_hamilton_depression_rating_scale_17_score_value_recorded_now 20.0) :named REQ4_COMPONENT0_OTHER_REQUIREMENTS))
(assert (! (not patient_has_started_or_increased_psychoactive_therapy_inthepast4weeks) :named REQ5_COMPONENT0_OTHER_REQUIREMENTS))
