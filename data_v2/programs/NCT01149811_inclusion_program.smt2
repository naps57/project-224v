;; ===================== QUALIFIER LINKER =====================
;; Rule: add (qualifier => stem) only when BOTH are Bool; remove (stem => qualifier); drop ill-typed implications.
;; Added_aux=4 Removed_reverse=0 Removed_illtyped=0 Skipped_nonbool_pairs=0
;; =============================================================

;; Declarations/definitions (original + any auto-added Bool stems)
(declare-const patient_age_value_recorded_now_in_years Real)
(declare-const patient_has_finding_of_intact_oral_mucosa_now Bool)
(declare-const patient_has_diagnosis_of_parkinson_disease_now Bool)
(declare-const patient_is_taking_levodopa_containing_product_now@@stable_at_least_3_daily_doses_for_4_weeks Bool)
(declare-const patient_hoehn_and_yahr_stage_value_recorded_now Real)
(declare-const patient_is_taking_other_medication_now Bool)
(declare-const patient_is_taking_other_medication_now@@stable_for_1_month Bool)
(declare-const patient_sex_is_female_now Bool)
(declare-const patient_is_postmenopausal_now@@for_at_least_1_year Bool)
(declare-const patient_is_surgically_sterile_now@@at_least_3_months Bool)
(declare-const patient_is_postmenopausal_now Bool)
(declare-const patient_is_surgically_sterile_now Bool)
(declare-const patient_is_taking_levodopa_containing_product_now Bool)

;; AUTO auxiliary (qualifier => stem) links [Bool→Bool]
(assert (! (=> patient_is_postmenopausal_now@@for_at_least_1_year patient_is_postmenopausal_now) :named AUTO_AUXILIARY_QUAL_IMPLIES_STEM_0))
(assert (! (=> patient_is_surgically_sterile_now@@at_least_3_months patient_is_surgically_sterile_now) :named AUTO_AUXILIARY_QUAL_IMPLIES_STEM_1))
(assert (! (=> patient_is_taking_levodopa_containing_product_now@@stable_at_least_3_daily_doses_for_4_weeks patient_is_taking_levodopa_containing_product_now) :named AUTO_AUXILIARY_QUAL_IMPLIES_STEM_2))
(assert (! (=> patient_is_taking_other_medication_now@@stable_for_1_month patient_is_taking_other_medication_now) :named AUTO_AUXILIARY_QUAL_IMPLIES_STEM_3))

;; Other kept assertions
(assert (! (and (>= patient_age_value_recorded_now_in_years 30.0) (<= patient_age_value_recorded_now_in_years 75.0)) :named REQ0_COMPONENT0_OTHER_REQUIREMENTS))
(assert (! patient_has_finding_of_intact_oral_mucosa_now :named REQ0_COMPONENT1_OTHER_REQUIREMENTS))
(assert (! patient_has_diagnosis_of_parkinson_disease_now :named REQ1_COMPONENT0_PRESCREEN_NOTES_MUST_COMPLETELY_SUFFICE))
(assert (! patient_is_taking_levodopa_containing_product_now@@stable_at_least_3_daily_doses_for_4_weeks :named REQ2_COMPONENT0_OTHER_REQUIREMENTS))
(assert (! (and (>= patient_hoehn_and_yahr_stage_value_recorded_now 2.0) (<= patient_hoehn_and_yahr_stage_value_recorded_now 4.0)) :named REQ3_COMPONENT0_OTHER_REQUIREMENTS))
(assert (! (=> patient_is_taking_other_medication_now patient_is_taking_other_medication_now@@stable_for_1_month) :named REQ4_COMPONENT0_OTHER_REQUIREMENTS))
(assert (! (=> patient_sex_is_female_now (or patient_is_postmenopausal_now@@for_at_least_1_year patient_is_surgically_sterile_now@@at_least_3_months)) :named REQ6_COMPONENT0_OTHER_REQUIREMENTS))
