;; ===================== QUALIFIER LINKER =====================
;; Rule: add (qualifier => stem) only when BOTH are Bool; remove (stem => qualifier); drop ill-typed implications.
;; Added_aux=0 Removed_reverse=0 Removed_illtyped=0 Skipped_nonbool_pairs=0
;; =============================================================

;; Declarations/definitions (original + any auto-added Bool stems)
(declare-const patient_has_diagnosis_of_systemic_mastocytosis_now Bool)
(declare-const patient_age_value_recorded_now_in_years Real)
(declare-const patient_time_since_major_surgery_or_radiation_value_recorded_now_withunit_weeks Real)
(declare-const patient_ecog_performance_status_value_recorded_now Real)
(declare-const patient_serum_bilirubin_value_recorded_now_withunit_mg_per_dl Real)
(declare-const patient_serum_bilirubin_upper_limit_of_normal_value_withunit_mg_per_dl Real)
(declare-const patient_alanine_aminotransferase_value_recorded_now_withunit_u_per_l Real)
(declare-const patient_alanine_aminotransferase_upper_limit_of_normal_value_withunit_u_per_l Real)

;; Other kept assertions
(assert (! patient_has_diagnosis_of_systemic_mastocytosis_now :named REQ0_COMPONENT0_PRESCREEN_NOTES_MUST_COMPLETELY_SUFFICE))
(assert (! (>= patient_age_value_recorded_now_in_years 18.0) :named REQ1_COMPONENT0_OTHER_REQUIREMENTS))
(assert (! (>= patient_time_since_major_surgery_or_radiation_value_recorded_now_withunit_weeks 2.0) :named REQ2_COMPONENT0_OTHER_REQUIREMENTS))
(assert (! (<= patient_ecog_performance_status_value_recorded_now 2.0) :named REQ3_COMPONENT0_OTHER_REQUIREMENTS))
(assert (! (<= patient_serum_bilirubin_value_recorded_now_withunit_mg_per_dl (* 1.5 patient_serum_bilirubin_upper_limit_of_normal_value_withunit_mg_per_dl)) :named REQ4_COMPONENT0_OTHER_REQUIREMENTS))
(assert (! (<= patient_alanine_aminotransferase_value_recorded_now_withunit_u_per_l (* 3.0 patient_alanine_aminotransferase_upper_limit_of_normal_value_withunit_u_per_l)) :named REQ4_COMPONENT1_OTHER_REQUIREMENTS))
