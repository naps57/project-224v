;; ===================== QUALIFIER LINKER =====================
;; Rule: add (qualifier => stem) only when BOTH are Bool; remove (stem => qualifier); drop ill-typed implications.
;; Added_aux=1 Removed_reverse=0 Removed_illtyped=0 Skipped_nonbool_pairs=0
;; =============================================================

;; Declarations/definitions (original + any auto-added Bool stems)
(declare-const patient_pao2_fio2_ratio_value_recorded_now Real)
(declare-const patient_age_value_recorded_now_in_years Real)
(declare-const patient_is_pregnant_now Bool)
(declare-const patient_systolic_blood_pressure_value_recorded_now_withunit_mm_hg Real)
(declare-const patient_glasgow_coma_scale_score_value_recorded_now Real)
(declare-const patient_airway_care_score_value_recorded_now Real)
(declare-const patient_has_finding_of_abnormality_precluding_noninvasive_ventilation_interface_fit_now Bool)
(declare-const patient_has_artificial_airway_now Bool)
(declare-const patient_has_contraindication_to_gastric_tube_insertion_now Bool)
(declare-const patient_number_of_organ_failures_value_recorded_now Int)
(declare-const patient_is_unwilling_to_undergo_nasogastric_catheter_placement_now Bool)
(declare-const patient_has_finding_of_phrenic_nerve_lesion_now Bool)
(declare-const patient_has_finding_of_diaphragmatic_weakness_now@@suspected Bool)
(declare-const patient_is_undergoing_home_noninvasive_ventilation_now Bool)
(declare-const patient_noninvasive_ventilation_duration_for_current_illness_value_recorded_now_withunit_hours Real)
(declare-const patient_has_failed_to_provide_informed_consent_now Bool)
(declare-const patient_has_finding_of_diaphragmatic_weakness_now Bool)

;; AUTO auxiliary (qualifier => stem) links [Bool→Bool]
(assert (! (=> patient_has_finding_of_diaphragmatic_weakness_now@@suspected patient_has_finding_of_diaphragmatic_weakness_now) :named AUTO_AUXILIARY_QUAL_IMPLIES_STEM_0))

;; Other kept assertions
(assert (! (not (or (< patient_age_value_recorded_now_in_years 18.0) (> patient_age_value_recorded_now_in_years 75.0))) :named REQ0_COMPONENT0_OTHER_REQUIREMENTS))
(assert (! (not patient_is_pregnant_now) :named REQ1_COMPONENT0_OTHER_REQUIREMENTS))
(assert (! (not (<= patient_pao2_fio2_ratio_value_recorded_now 100.0)) :named REQ2_COMPONENT0_OTHER_REQUIREMENTS))
(assert (! (not (< patient_systolic_blood_pressure_value_recorded_now_withunit_mm_hg 90.0)) :named REQ3_COMPONENT0_OTHER_REQUIREMENTS))
(assert (! (not (< patient_glasgow_coma_scale_score_value_recorded_now 8.0)) :named REQ4_COMPONENT0_OTHER_REQUIREMENTS))
(assert (! (not (>= patient_airway_care_score_value_recorded_now 12.0)) :named REQ5_COMPONENT0_OTHER_REQUIREMENTS))
(assert (! (not patient_has_finding_of_abnormality_precluding_noninvasive_ventilation_interface_fit_now) :named REQ6_COMPONENT0_OTHER_REQUIREMENTS))
(assert (! (not patient_has_artificial_airway_now) :named REQ7_COMPONENT0_OTHER_REQUIREMENTS))
(assert (! (not patient_has_contraindication_to_gastric_tube_insertion_now) :named REQ8_COMPONENT0_OTHER_REQUIREMENTS))
(assert (! (not (> patient_number_of_organ_failures_value_recorded_now 2)) :named REQ9_COMPONENT0_OTHER_REQUIREMENTS))
(assert (! (not patient_is_unwilling_to_undergo_nasogastric_catheter_placement_now) :named REQ10_COMPONENT0_CAN_ALWAYS_GO_FROM_SATISFIED_TO_NOTSATISFIED))
(assert (! (not patient_has_finding_of_phrenic_nerve_lesion_now) :named REQ11_COMPONENT0_OTHER_REQUIREMENTS))
(assert (! (not patient_has_finding_of_diaphragmatic_weakness_now@@suspected) :named REQ12_COMPONENT0_OTHER_REQUIREMENTS))
(assert (! (not patient_is_undergoing_home_noninvasive_ventilation_now) :named REQ13_COMPONENT0_OTHER_REQUIREMENTS))
(assert (! (not (> patient_noninvasive_ventilation_duration_for_current_illness_value_recorded_now_withunit_hours 1.0)) :named REQ14_COMPONENT0_OTHER_REQUIREMENTS))
(assert (! (not patient_has_failed_to_provide_informed_consent_now) :named REQ15_COMPONENT0_CAN_ALWAYS_GO_FROM_SATISFIED_TO_NOTSATISFIED))
