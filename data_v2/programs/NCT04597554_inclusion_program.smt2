;; ===================== QUALIFIER LINKER =====================
;; Rule: add (qualifier => stem) only when BOTH are Bool; remove (stem => qualifier); drop ill-typed implications.
;; Added_aux=0 Removed_reverse=0 Removed_illtyped=0 Skipped_nonbool_pairs=0
;; =============================================================

;; Declarations/definitions (original + any auto-added Bool stems)
(declare-const patient_age_value_recorded_now_in_years Real)
(declare-const patient_body_mass_index_value_recorded_now_withunit_kg_per_m2 Real)
(declare-const patient_has_finding_of_healthy_or_stable_controlled_chronic_condition_now Bool)

;; Other kept assertions
(assert (! (and (>= patient_age_value_recorded_now_in_years 40.0) (<= patient_age_value_recorded_now_in_years 80.0)) :named REQ1_COMPONENT0_OTHER_REQUIREMENTS))
(assert (! (and (>= patient_body_mass_index_value_recorded_now_withunit_kg_per_m2 25.0) (<= patient_body_mass_index_value_recorded_now_withunit_kg_per_m2 40.0)) :named REQ2_COMPONENT0_PRESCREEN_NOTES_MUST_COMPLETELY_SUFFICE))
(assert (! patient_has_finding_of_healthy_or_stable_controlled_chronic_condition_now :named REQ6_COMPONENT0_OTHER_REQUIREMENTS))
