;; ===================== QUALIFIER LINKER =====================
;; Rule: add (qualifier => stem) only when BOTH are Bool; remove (stem => qualifier); drop ill-typed implications.
;; Added_aux=0 Removed_reverse=0 Removed_illtyped=0 Skipped_nonbool_pairs=0
;; =============================================================

;; Declarations/definitions (original + any auto-added Bool stems)
(declare-const patient_age_value_recorded_now_in_years Real)
(declare-const patient_fasting_plasma_glucose_value_recorded_now_withunit_mg_per_dl Real)
(declare-const patient_hemoglobin_a1c_value_recorded_now_withunit_percent Real)

;; Other kept assertions
(assert (! (and (>= patient_age_value_recorded_now_in_years 18.0) (<= patient_age_value_recorded_now_in_years 70.0)) :named REQ0_COMPONENT0_OTHER_REQUIREMENTS))
(assert (! (or (and (>= patient_fasting_plasma_glucose_value_recorded_now_withunit_mg_per_dl 100.0) (<= patient_fasting_plasma_glucose_value_recorded_now_withunit_mg_per_dl 125.0)) (and (>= patient_hemoglobin_a1c_value_recorded_now_withunit_percent 5.7) (<= patient_hemoglobin_a1c_value_recorded_now_withunit_percent 6.4))) :named REQ1_COMPONENT0_PRESCREEN_NOTES_MUST_COMPLETELY_SUFFICE))
