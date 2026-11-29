;; ===================== QUALIFIER LINKER =====================
;; Rule: add (qualifier => stem) only when BOTH are Bool; remove (stem => qualifier); drop ill-typed implications.
;; Added_aux=2 Removed_reverse=0 Removed_illtyped=0 Skipped_nonbool_pairs=0
;; =============================================================

;; Declarations/definitions (original + any auto-added Bool stems)
(declare-const patient_has_diagnosis_of_differentiated_thyroid_carcinoma_now Bool)
(declare-const patient_has_diagnosis_of_thyroid_carcinoma_now@@aggressive_histological_subtype Bool)
(declare-const patient_has_diagnosis_of_thyroid_carcinoma_now Bool)
(declare-const patient_has_undergone_total_thyroidectomy_inthehistory@@complete_r0_resection Bool)
(declare-const patient_time_since_total_thyroidectomy_value_recorded_now_withunit_months Real)
(declare-const patient_has_finding_of_low_risk_thyroid_cancer_tnm_stage_now Bool)
(declare-const patient_has_finding_of_postoperative_neck_ultrasound_without_suspicious_lateral_nodes_now Bool)
(declare-const patient_age_value_recorded_now_in_years Real)
(declare-const patient_ecog_performance_status_value_recorded_now Real)
(declare-const patient_is_able_to_be_followed_annually_for_5_years_now Bool)
(declare-const patient_has_undergone_total_thyroidectomy_inthehistory Bool)

;; Existing auxiliary assertions
(assert (! (=> patient_has_diagnosis_of_differentiated_thyroid_carcinoma_now patient_has_diagnosis_of_thyroid_carcinoma_now) :named REQ0_AUXILIARY0))

;; AUTO auxiliary (qualifier => stem) links [Bool→Bool]
(assert (! (=> patient_has_diagnosis_of_thyroid_carcinoma_now@@aggressive_histological_subtype patient_has_diagnosis_of_thyroid_carcinoma_now) :named AUTO_AUXILIARY_QUAL_IMPLIES_STEM_0))
(assert (! (=> patient_has_undergone_total_thyroidectomy_inthehistory@@complete_r0_resection patient_has_undergone_total_thyroidectomy_inthehistory) :named AUTO_AUXILIARY_QUAL_IMPLIES_STEM_1))

;; Other kept assertions
(assert (! patient_has_diagnosis_of_differentiated_thyroid_carcinoma_now :named REQ0_COMPONENT0_PRESCREEN_NOTES_MUST_COMPLETELY_SUFFICE))
(assert (! (not patient_has_diagnosis_of_thyroid_carcinoma_now@@aggressive_histological_subtype) :named REQ0_COMPONENT1_OTHER_REQUIREMENTS))
(assert (! patient_has_undergone_total_thyroidectomy_inthehistory@@complete_r0_resection :named REQ1_COMPONENT0_OTHER_REQUIREMENTS))
(assert (! (and (>= patient_time_since_total_thyroidectomy_value_recorded_now_withunit_months 2.0) (<= patient_time_since_total_thyroidectomy_value_recorded_now_withunit_months 5.0)) :named REQ2_COMPONENT0_OTHER_REQUIREMENTS))
(assert (! patient_has_finding_of_low_risk_thyroid_cancer_tnm_stage_now :named REQ3_COMPONENT0_OTHER_REQUIREMENTS))
(assert (! patient_has_finding_of_postoperative_neck_ultrasound_without_suspicious_lateral_nodes_now :named REQ4_COMPONENT0_OTHER_REQUIREMENTS))
(assert (! (>= patient_age_value_recorded_now_in_years 18.0) :named REQ5_COMPONENT0_OTHER_REQUIREMENTS))
(assert (! (<= patient_ecog_performance_status_value_recorded_now 1.0) :named REQ6_COMPONENT0_OTHER_REQUIREMENTS))
(assert (! patient_is_able_to_be_followed_annually_for_5_years_now :named REQ8_COMPONENT0_OTHER_REQUIREMENTS))
(assert (! true :named REQ10_COMPONENT0_OTHER_REQUIREMENTS))
