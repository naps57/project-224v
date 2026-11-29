;; ===================== QUALIFIER LINKER =====================
;; Rule: add (qualifier => stem) only when BOTH are Bool; remove (stem => qualifier); drop ill-typed implications.
;; Added_aux=0 Removed_reverse=0 Removed_illtyped=0 Skipped_nonbool_pairs=0
;; =============================================================

;; Declarations/definitions (original + any auto-added Bool stems)
(declare-const patient_age_value_recorded_now_in_years Real)
(declare-const patient_has_diagnosis_of_polycystic_ovary_syndrome_now Bool)
(declare-const patient_body_mass_index_value_recorded_now_withunit_kg_per_m2 Real)
(declare-const patient_has_diagnosis_of_hypertensive_disorder_now Bool)
(declare-const patient_has_diagnosis_of_type_2_diabetes_mellitus_now Bool)
(declare-const patient_has_diagnosis_of_dyslipidemia_now Bool)

;; Other kept assertions
(assert (! (and (>= patient_age_value_recorded_now_in_years 18.0) (<= patient_age_value_recorded_now_in_years 40.0)) :named REQ0_COMPONENT0_OTHER_REQUIREMENTS))
(assert (! patient_has_diagnosis_of_polycystic_ovary_syndrome_now :named REQ1_COMPONENT0_PRESCREEN_NOTES_MUST_COMPLETELY_SUFFICE))
(assert (! (or (and (>= patient_body_mass_index_value_recorded_now_withunit_kg_per_m2 27.0) (or patient_has_diagnosis_of_hypertensive_disorder_now patient_has_diagnosis_of_type_2_diabetes_mellitus_now patient_has_diagnosis_of_dyslipidemia_now)) (and (>= patient_body_mass_index_value_recorded_now_withunit_kg_per_m2 30.0) (<= patient_body_mass_index_value_recorded_now_withunit_kg_per_m2 45.0))) :named REQ2_COMPONENT0_OTHER_REQUIREMENTS))
