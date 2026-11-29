;; ===================== QUALIFIER LINKER =====================
;; Rule: add (qualifier => stem) only when BOTH are Bool; remove (stem => qualifier); drop ill-typed implications.
;; Added_aux=0 Removed_reverse=0 Removed_illtyped=0 Skipped_nonbool_pairs=0
;; =============================================================

;; Declarations/definitions (original + any auto-added Bool stems)
(declare-const patient_has_finding_of_healthy_now Bool)
(declare-const patient_age_value_recorded_now_withunit_months Real)
(declare-const patient_has_finding_of_normal_intelligence_now Bool)
(declare-const patient_has_undergone_meningococcal_group_a_c_vaccination_inthehistory Bool)
(declare-const patient_has_undergone_haemophilus_influenzae_type_b_vaccination_inthehistory Bool)
(declare-const patient_axillary_temperature_value_recorded_now_withunit_celsius Real)

;; Other kept assertions
(assert (! patient_has_finding_of_healthy_now :named REQ0_COMPONENT0_OTHER_REQUIREMENTS))
(assert (! (and (>= patient_age_value_recorded_now_withunit_months 6.0) (<= patient_age_value_recorded_now_withunit_months 60.0)) :named REQ0_COMPONENT1_OTHER_REQUIREMENTS))
(assert (! patient_has_finding_of_normal_intelligence_now :named REQ0_COMPONENT2_OTHER_REQUIREMENTS))
(assert (! patient_has_finding_of_healthy_now :named REQ2_COMPONENT0_OTHER_REQUIREMENTS))
(assert (! (not (or patient_has_undergone_meningococcal_group_a_c_vaccination_inthehistory patient_has_undergone_haemophilus_influenzae_type_b_vaccination_inthehistory)) :named REQ4_COMPONENT0_OTHER_REQUIREMENTS))
(assert (! (< patient_axillary_temperature_value_recorded_now_withunit_celsius 37.0) :named REQ5_COMPONENT0_OTHER_REQUIREMENTS))
