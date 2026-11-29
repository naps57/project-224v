;; ===================== QUALIFIER LINKER =====================
;; Rule: add (qualifier => stem) only when BOTH are Bool; remove (stem => qualifier); drop ill-typed implications.
;; Added_aux=1 Removed_reverse=0 Removed_illtyped=0 Skipped_nonbool_pairs=0
;; =============================================================

;; Declarations/definitions (original + any auto-added Bool stems)
(declare-const patient_has_diagnosis_of_hypothyroidism_now@@prolonged Bool)
(declare-const patient_serum_thyroxine_value_recorded_now_withunit_ng_per_dl Real)
(declare-const patient_serum_free_thyroxine_value_recorded_now_withunit_mcg_per_dl Real)
(declare-const patient_thyroid_stimulating_hormone_value_recorded_now_withunit_miu_per_l Real)
(declare-const patient_has_finding_of_growth_failure_now Bool)
(declare-const patient_bone_age_delay_value_recorded_now_withunit_standard_deviations Real)
(declare-const patient_sex_is_female_now Bool)
(declare-const patient_sex_is_male_now Bool)
(declare-const patient_age_value_recorded_now_in_years Real)
(declare-const patient_has_finding_of_chronic_disease_now Bool)
(declare-const patient_has_diagnosis_of_hypothyroidism_now Bool)

;; AUTO auxiliary (qualifier => stem) links [Bool→Bool]
(assert (! (=> patient_has_diagnosis_of_hypothyroidism_now@@prolonged patient_has_diagnosis_of_hypothyroidism_now) :named AUTO_AUXILIARY_QUAL_IMPLIES_STEM_0))

;; Other kept assertions
(assert (! patient_has_diagnosis_of_hypothyroidism_now@@prolonged :named REQ0_COMPONENT0_PRESCREEN_NOTES_MUST_COMPLETELY_SUFFICE))
(assert (! (< patient_serum_thyroxine_value_recorded_now_withunit_ng_per_dl 5.0) :named REQ0_COMPONENT1_OTHER_REQUIREMENTS))
(assert (! (< patient_serum_free_thyroxine_value_recorded_now_withunit_mcg_per_dl 1.0) :named REQ0_COMPONENT2_OTHER_REQUIREMENTS))
(assert (! (> patient_thyroid_stimulating_hormone_value_recorded_now_withunit_miu_per_l 10.0) :named REQ0_COMPONENT3_OTHER_REQUIREMENTS))
(assert (! patient_has_finding_of_growth_failure_now :named REQ0_COMPONENT4_OTHER_REQUIREMENTS))
(assert (! (>= patient_bone_age_delay_value_recorded_now_withunit_standard_deviations 2.0) :named REQ0_COMPONENT5_OTHER_REQUIREMENTS))
(assert (! (or (and patient_sex_is_female_now (>= patient_age_value_recorded_now_in_years 8.0) (<= patient_age_value_recorded_now_in_years 16.0)) (and patient_sex_is_male_now (>= patient_age_value_recorded_now_in_years 9.0) (<= patient_age_value_recorded_now_in_years 17.0))) :named REQ1_COMPONENT0_PRESCREEN_NOTES_MUST_COMPLETELY_SUFFICE))
(assert (! (not patient_has_finding_of_chronic_disease_now) :named REQ2_COMPONENT0_OTHER_REQUIREMENTS))
