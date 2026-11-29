;; ===================== QUALIFIER LINKER =====================
;; Rule: add (qualifier => stem) only when BOTH are Bool; remove (stem => qualifier); drop ill-typed implications.
;; Added_aux=1 Removed_reverse=0 Removed_illtyped=0 Skipped_nonbool_pairs=0
;; =============================================================

;; Declarations/definitions (original + any auto-added Bool stems)
(declare-const patient_body_mass_index_value_recorded_now_withunit_kg_per_m2 Real)
(declare-const patient_apnea_hypopnea_index_value_recorded_now_withunit_events_per_hour Real)
(declare-const patient_has_finding_of_comorbidity_now@@significant Bool)
(declare-const patient_is_able_to_exercise_now Bool)
(declare-const patient_has_finding_of_comorbidity_now Bool)

;; AUTO auxiliary (qualifier => stem) links [Bool→Bool]
(assert (! (=> patient_has_finding_of_comorbidity_now@@significant patient_has_finding_of_comorbidity_now) :named AUTO_AUXILIARY_QUAL_IMPLIES_STEM_0))

;; Other kept assertions
(assert (! (>= patient_body_mass_index_value_recorded_now_withunit_kg_per_m2 30.0) :named REQ0_COMPONENT0_PRESCREEN_NOTES_MUST_COMPLETELY_SUFFICE))
(assert (! (> patient_apnea_hypopnea_index_value_recorded_now_withunit_events_per_hour 10.0) :named REQ1_COMPONENT0_OTHER_REQUIREMENTS))
(assert (! (not patient_has_finding_of_comorbidity_now@@significant) :named REQ2_COMPONENT0_OTHER_REQUIREMENTS))
(assert (! patient_is_able_to_exercise_now :named REQ3_COMPONENT0_OTHER_REQUIREMENTS))
