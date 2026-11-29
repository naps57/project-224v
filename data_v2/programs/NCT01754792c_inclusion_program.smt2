;; ===================== QUALIFIER LINKER =====================
;; Rule: add (qualifier => stem) only when BOTH are Bool; remove (stem => qualifier); drop ill-typed implications.
;; Added_aux=0 Removed_reverse=0 Removed_illtyped=0 Skipped_nonbool_pairs=0
;; =============================================================

;; Declarations/definitions (original + any auto-added Bool stems)
(declare-const patient_age_value_recorded_now_in_years Real)
(declare-const patient_has_finding_of_fasting_plasma_glucose_at_least_126_on_two_occasions_now Bool)
(declare-const patient_two_hour_oral_glucose_tolerance_test_glucose_value_recorded_now_withunit_mg_per_dl Real)
(declare-const patient_has_diagnosis_of_type_2_diabetes_mellitus_now Bool)

;; Existing auxiliary assertions
(assert (! (=> (or patient_has_finding_of_fasting_plasma_glucose_at_least_126_on_two_occasions_now (>= patient_two_hour_oral_glucose_tolerance_test_glucose_value_recorded_now_withunit_mg_per_dl 200.0)) patient_has_diagnosis_of_type_2_diabetes_mellitus_now) :named REQ1_AUXILIARY0))

;; Other kept assertions
(assert (! (and (>= patient_age_value_recorded_now_in_years 18.0) (<= patient_age_value_recorded_now_in_years 70.0)) :named REQ0_COMPONENT0_OTHER_REQUIREMENTS))
(assert (! patient_has_diagnosis_of_type_2_diabetes_mellitus_now :named REQ1_COMPONENT0_PRESCREEN_NOTES_MUST_COMPLETELY_SUFFICE))
(assert (! (or patient_has_finding_of_fasting_plasma_glucose_at_least_126_on_two_occasions_now (>= patient_two_hour_oral_glucose_tolerance_test_glucose_value_recorded_now_withunit_mg_per_dl 200.0)) :named REQ1_COMPONENT1_OTHER_REQUIREMENTS))
