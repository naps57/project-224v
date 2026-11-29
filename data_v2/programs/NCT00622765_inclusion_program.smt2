;; ===================== QUALIFIER LINKER =====================
;; Rule: add (qualifier => stem) only when BOTH are Bool; remove (stem => qualifier); drop ill-typed implications.
;; Added_aux=1 Removed_reverse=0 Removed_illtyped=0 Skipped_nonbool_pairs=0
;; =============================================================

;; Declarations/definitions (original + any auto-added Bool stems)
(declare-const patient_body_mass_index_value_recorded_now_withunit_kg_per_m2 Real)
(declare-const patient_has_diagnosis_of_hypertensive_disorder_now@@controlled Bool)
(declare-const patient_has_diagnosis_of_dyslipidemia_now Bool)
(declare-const patient_has_finding_of_stable_dose_of_antihypertensive_or_lipid_lowering_drugs_for_2_months_now Bool)
(declare-const patient_is_taking_antihypertensive_or_lipid_lowering_agent_now Bool)
(declare-const patient_weight_change_value_recorded_inthepast3months_withunit_kg Real)
(declare-const patient_eats_breakfast_and_dinner_daily_now Bool)
(declare-const patient_is_able_to_swallow_capsule_now Bool)
(declare-const patient_fasting_plasma_glucose_value_recorded_now_withunit_mg_per_dl Real)
(declare-const patient_has_diagnosis_of_hypertensive_disorder_now Bool)

;; AUTO auxiliary (qualifier => stem) links [Bool→Bool]
(assert (! (=> patient_has_diagnosis_of_hypertensive_disorder_now@@controlled patient_has_diagnosis_of_hypertensive_disorder_now) :named AUTO_AUXILIARY_QUAL_IMPLIES_STEM_0))

;; Other kept assertions
(assert (! (and (< patient_body_mass_index_value_recorded_now_withunit_kg_per_m2 50.0) (or (>= patient_body_mass_index_value_recorded_now_withunit_kg_per_m2 30.0) (and (>= patient_body_mass_index_value_recorded_now_withunit_kg_per_m2 27.0) (or patient_has_diagnosis_of_hypertensive_disorder_now@@controlled patient_has_diagnosis_of_dyslipidemia_now)))) :named REQ0_COMPONENT0_PRESCREEN_NOTES_MUST_COMPLETELY_SUFFICE))
(assert (! (=> patient_is_taking_antihypertensive_or_lipid_lowering_agent_now patient_has_finding_of_stable_dose_of_antihypertensive_or_lipid_lowering_drugs_for_2_months_now) :named REQ0_COMPONENT1_OTHER_REQUIREMENTS))
(assert (! (<= patient_weight_change_value_recorded_inthepast3months_withunit_kg 5.0) :named REQ1_COMPONENT0_OTHER_REQUIREMENTS))
(assert (! patient_eats_breakfast_and_dinner_daily_now :named REQ2_COMPONENT0_OTHER_REQUIREMENTS))
(assert (! patient_is_able_to_swallow_capsule_now :named REQ3_COMPONENT0_OTHER_REQUIREMENTS))
(assert (! (< patient_fasting_plasma_glucose_value_recorded_now_withunit_mg_per_dl 126.0) :named REQ4_COMPONENT0_OTHER_REQUIREMENTS))
