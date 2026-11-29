;; ===================== QUALIFIER LINKER =====================
;; Rule: add (qualifier => stem) only when BOTH are Bool; remove (stem => qualifier); drop ill-typed implications.
;; Added_aux=1 Removed_reverse=0 Removed_illtyped=0 Skipped_nonbool_pairs=0
;; =============================================================

;; Declarations/definitions (original + any auto-added Bool stems)
(declare-const patient_has_diagnosis_of_parkinson_disease_now Bool)
(declare-const patient_has_finding_of_levodopa_responsiveness_now Bool)
(declare-const patient_hoehn_and_yahr_stage_value_recorded_now Real)
(declare-const patient_has_finding_of_motor_fluctuations_now Bool)
(declare-const patient_is_taking_levodopa_containing_product_now@@stable Bool)
(declare-const patient_levodopa_daily_dose_value_recorded_now_withunit_mg Real)
(declare-const patient_sex_is_female_now Bool)
(declare-const patient_has_childbearing_potential_now Bool)
(declare-const patient_is_taking_levodopa_containing_product_now Bool)

;; Existing auxiliary assertions
(assert (! (=> patient_has_finding_of_levodopa_responsiveness_now patient_has_diagnosis_of_parkinson_disease_now) :named REQ0_AUXILIARY0))

;; AUTO auxiliary (qualifier => stem) links [Bool→Bool]
(assert (! (=> patient_is_taking_levodopa_containing_product_now@@stable patient_is_taking_levodopa_containing_product_now) :named AUTO_AUXILIARY_QUAL_IMPLIES_STEM_0))

;; Other kept assertions
(assert (! patient_has_finding_of_levodopa_responsiveness_now :named REQ0_COMPONENT0_PRESCREEN_NOTES_MUST_COMPLETELY_SUFFICE))
(assert (! (and (>= patient_hoehn_and_yahr_stage_value_recorded_now 2.0) (<= patient_hoehn_and_yahr_stage_value_recorded_now 3.0)) :named REQ1_COMPONENT0_OTHER_REQUIREMENTS))
(assert (! patient_has_finding_of_motor_fluctuations_now :named REQ2_COMPONENT0_OTHER_REQUIREMENTS))
(assert (! patient_is_taking_levodopa_containing_product_now@@stable :named REQ3_COMPONENT0_OTHER_REQUIREMENTS))
(assert (! (>= patient_levodopa_daily_dose_value_recorded_now_withunit_mg 300.0) :named REQ3_COMPONENT1_OTHER_REQUIREMENTS))
(assert (! (not (and patient_sex_is_female_now patient_has_childbearing_potential_now)) :named REQ4_COMPONENT0_OTHER_REQUIREMENTS))
