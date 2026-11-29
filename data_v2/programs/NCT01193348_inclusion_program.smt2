;; ===================== QUALIFIER LINKER =====================
;; Rule: add (qualifier => stem) only when BOTH are Bool; remove (stem => qualifier); drop ill-typed implications.
;; Added_aux=0 Removed_reverse=0 Removed_illtyped=0 Skipped_nonbool_pairs=0
;; =============================================================

;; Declarations/definitions (original + any auto-added Bool stems)
(declare-const patient_has_diagnosis_of_atypical_hemolytic_uremic_syndrome_now Bool)
(declare-const patient_age_value_recorded_now_in_years Real)
(declare-const patient_body_weight_value_recorded_now_withunit_kg Real)
(declare-const patient_has_finding_of_platelet_count_below_lower_limit_of_normal_now Bool)
(declare-const patient_lactate_dehydrogenase_value_recorded_now_withunit_u_per_l Real)
(declare-const patient_lactate_dehydrogenase_upper_limit_of_normal_value_withunit_u_per_l Real)
(declare-const patient_has_finding_of_hemoglobin_at_or_below_lower_limit_of_normal_now Bool)
(declare-const patient_has_finding_of_fragmented_red_blood_cells_now Bool)
(declare-const patient_has_finding_of_negative_coombs_test_now Bool)
(declare-const patient_has_finding_of_serum_creatinine_at_or_above_97th_percentile_for_age_now Bool)
(declare-const patient_requires_dialysis_for_acute_renal_failure_now Bool)
(declare-const patient_has_finding_of_complement_regulatory_genetic_abnormality_or_anti_complement_factor_antibody_now Bool)
(declare-const patient_has_finding_of_known_causes_of_hemolytic_uremic_syndrome_ruled_out_now Bool)

;; Other kept assertions
(assert (! patient_has_diagnosis_of_atypical_hemolytic_uremic_syndrome_now :named REQ1_COMPONENT0_PRESCREEN_NOTES_MUST_COMPLETELY_SUFFICE))
(assert (! (and (>= patient_age_value_recorded_now_in_years 0.083) (<= patient_age_value_recorded_now_in_years 18.0)) :named REQ2_COMPONENT0_OTHER_REQUIREMENTS))
(assert (! (>= patient_body_weight_value_recorded_now_withunit_kg 5.0) :named REQ2_COMPONENT1_OTHER_REQUIREMENTS))
(assert (! patient_has_finding_of_platelet_count_below_lower_limit_of_normal_now :named REQ3_COMPONENT0_OTHER_REQUIREMENTS))
(assert (! (>= patient_lactate_dehydrogenase_value_recorded_now_withunit_u_per_l (* 1.5 patient_lactate_dehydrogenase_upper_limit_of_normal_value_withunit_u_per_l)) :named REQ4_COMPONENT0_OTHER_REQUIREMENTS))
(assert (! patient_has_finding_of_hemoglobin_at_or_below_lower_limit_of_normal_now :named REQ4_COMPONENT1_OTHER_REQUIREMENTS))
(assert (! patient_has_finding_of_fragmented_red_blood_cells_now :named REQ4_COMPONENT2_OTHER_REQUIREMENTS))
(assert (! patient_has_finding_of_negative_coombs_test_now :named REQ4_COMPONENT3_OTHER_REQUIREMENTS))
(assert (! (or patient_has_finding_of_serum_creatinine_at_or_above_97th_percentile_for_age_now patient_requires_dialysis_for_acute_renal_failure_now) :named REQ5_COMPONENT0_OTHER_REQUIREMENTS))
(assert (! (or patient_has_finding_of_complement_regulatory_genetic_abnormality_or_anti_complement_factor_antibody_now patient_has_finding_of_known_causes_of_hemolytic_uremic_syndrome_ruled_out_now) :named REQ6_COMPONENT0_OTHER_REQUIREMENTS))
