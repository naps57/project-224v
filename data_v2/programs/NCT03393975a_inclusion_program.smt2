;; ===================== QUALIFIER LINKER =====================
;; Rule: add (qualifier => stem) only when BOTH are Bool; remove (stem => qualifier); drop ill-typed implications.
;; Added_aux=2 Removed_reverse=0 Removed_illtyped=0 Skipped_nonbool_pairs=0
;; =============================================================

;; Declarations/definitions (original + any auto-added Bool stems)
(declare-const patient_age_value_recorded_now_in_years Real)
(declare-const patient_has_diagnosis_of_hereditary_adamts13_deficiency_now Bool)
(declare-const patient_has_diagnosis_of_hereditary_adamts13_deficiency_now@@confirmed_by_molecular_genetic_testing Bool)
(declare-const patient_adamts13_activity_value_recorded_now_withunit_percent Real)
(declare-const patient_is_receiving_standard_of_care_prophylaxis_now Bool)
(declare-const patient_platelet_count_value_recorded_now_withunit_per_microliter Real)
(declare-const patient_lactate_dehydrogenase_value_recorded_now_withunit_u_per_l Real)
(declare-const patient_lactate_dehydrogenase_upper_limit_of_normal_value_withunit_u_per_l Real)
(declare-const patient_has_finding_of_ttp_event_inthehistory Bool)
(declare-const patient_is_able_to_tolerate_standard_of_care_prophylaxis_now Bool)
(declare-const patient_karnofsky_performance_status_value_recorded_now_withunit_percent Real)
(declare-const patient_lansky_performance_status_value_recorded_now_withunit_percent Real)
(declare-const patient_has_finding_of_hepatitis_c_positive_now Bool)
(declare-const patient_has_finding_of_hepatitis_c_positive_now@@chronic_stable Bool)

;; AUTO auxiliary (qualifier => stem) links [Bool→Bool]
(assert (! (=> patient_has_diagnosis_of_hereditary_adamts13_deficiency_now@@confirmed_by_molecular_genetic_testing patient_has_diagnosis_of_hereditary_adamts13_deficiency_now) :named AUTO_AUXILIARY_QUAL_IMPLIES_STEM_0))
(assert (! (=> patient_has_finding_of_hepatitis_c_positive_now@@chronic_stable patient_has_finding_of_hepatitis_c_positive_now) :named AUTO_AUXILIARY_QUAL_IMPLIES_STEM_1))

;; Other kept assertions
(assert (! (and (>= patient_age_value_recorded_now_in_years 0.0) (<= patient_age_value_recorded_now_in_years 70.0)) :named REQ1_COMPONENT0_OTHER_REQUIREMENTS))
(assert (! patient_has_diagnosis_of_hereditary_adamts13_deficiency_now :named REQ2_COMPONENT0_PRESCREEN_NOTES_MUST_COMPLETELY_SUFFICE))
(assert (! patient_has_diagnosis_of_hereditary_adamts13_deficiency_now@@confirmed_by_molecular_genetic_testing :named REQ3_COMPONENT0_OTHER_REQUIREMENTS))
(assert (! (or (< patient_adamts13_activity_value_recorded_now_withunit_percent 10.0) patient_is_receiving_standard_of_care_prophylaxis_now) :named REQ4_COMPONENT0_OTHER_REQUIREMENTS))
(assert (! true :named REQ5_COMPONENT0_OTHER_REQUIREMENTS))
(assert (! (not (and (< patient_platelet_count_value_recorded_now_withunit_per_microliter 100000.0) (> patient_lactate_dehydrogenase_value_recorded_now_withunit_u_per_l (* 2.0 patient_lactate_dehydrogenase_upper_limit_of_normal_value_withunit_u_per_l)))) :named REQ6_COMPONENT0_OTHER_REQUIREMENTS))
(assert (! (or patient_is_receiving_standard_of_care_prophylaxis_now (and patient_has_finding_of_ttp_event_inthehistory patient_is_able_to_tolerate_standard_of_care_prophylaxis_now)) :named REQ7_COMPONENT0_OTHER_REQUIREMENTS))
(assert (! (=> (>= patient_age_value_recorded_now_in_years 16.0) (>= patient_karnofsky_performance_status_value_recorded_now_withunit_percent 70.0)) :named REQ8_COMPONENT0_OTHER_REQUIREMENTS))
(assert (! (=> (< patient_age_value_recorded_now_in_years 16.0) (>= patient_lansky_performance_status_value_recorded_now_withunit_percent 80.0)) :named REQ8_COMPONENT1_OTHER_REQUIREMENTS))
(assert (! (=> patient_has_finding_of_hepatitis_c_positive_now patient_has_finding_of_hepatitis_c_positive_now@@chronic_stable) :named REQ9_COMPONENT0_OTHER_REQUIREMENTS))
