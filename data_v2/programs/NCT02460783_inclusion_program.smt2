;; ===================== QUALIFIER LINKER =====================
;; Rule: add (qualifier => stem) only when BOTH are Bool; remove (stem => qualifier); drop ill-typed implications.
;; Added_aux=0 Removed_reverse=0 Removed_illtyped=0 Skipped_nonbool_pairs=0
;; =============================================================

;; Declarations/definitions (original + any auto-added Bool stems)
(declare-const patient_body_mass_index_value_recorded_now_withunit_kg_per_m2 Real)
(declare-const patient_body_weight_value_recorded_now_withunit_lb Real)
(declare-const patient_age_value_recorded_now_in_years Real)
(declare-const patient_homa_ir_value_recorded_now Real)
(declare-const patient_mini_mental_state_examination_score_value_recorded_now Real)

;; Other kept assertions
(assert (! (>= patient_body_mass_index_value_recorded_now_withunit_kg_per_m2 27.0) :named REQ0_COMPONENT0_PRESCREEN_NOTES_MUST_COMPLETELY_SUFFICE))
(assert (! (<= patient_body_weight_value_recorded_now_withunit_lb 350.0) :named REQ0_COMPONENT1_OTHER_REQUIREMENTS))
(assert (! (and (>= patient_age_value_recorded_now_in_years 55.0) (<= patient_age_value_recorded_now_in_years 70.0)) :named REQ1_COMPONENT0_OTHER_REQUIREMENTS))
(assert (! (>= patient_homa_ir_value_recorded_now 1.8) :named REQ2_COMPONENT0_OTHER_REQUIREMENTS))
(assert (! (>= patient_mini_mental_state_examination_score_value_recorded_now 26.0) :named REQ3_COMPONENT0_OTHER_REQUIREMENTS))
