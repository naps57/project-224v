;; ===================== QUALIFIER LINKER =====================
;; Rule: add (qualifier => stem) only when BOTH are Bool; remove (stem => qualifier); drop ill-typed implications.
;; Added_aux=0 Removed_reverse=0 Removed_illtyped=0 Skipped_nonbool_pairs=0
;; =============================================================

;; Declarations/definitions (original + any auto-added Bool stems)
(declare-const patient_age_value_recorded_now_withunit_months Real)
(declare-const patient_has_finding_of_fowler_stephens_orchiopexy_appropriate_now Bool)
(declare-const patient_has_diagnosis_of_bilateral_cryptorchidism_now Bool)
(declare-const patient_has_finding_of_solitary_testis_now Bool)
(declare-const patient_has_finding_of_testis_reaching_contralateral_internal_ring_without_vessel_division_now Bool)
(declare-const patient_is_selected_for_single_stage_primary_orchidopexy_by_surgeon_now Bool)

;; Other kept assertions
(assert (! (not (> patient_age_value_recorded_now_withunit_months 36.0)) :named REQ0_COMPONENT0_OTHER_REQUIREMENTS))
(assert (! (not (< patient_age_value_recorded_now_withunit_months 4.0)) :named REQ1_COMPONENT0_OTHER_REQUIREMENTS))
(assert (! (not patient_has_diagnosis_of_bilateral_cryptorchidism_now) :named REQ2_COMPONENT0_OTHER_REQUIREMENTS))
(assert (! (not patient_has_finding_of_solitary_testis_now) :named REQ3_COMPONENT0_OTHER_REQUIREMENTS))
(assert (! (not (not patient_has_finding_of_fowler_stephens_orchiopexy_appropriate_now)) :named REQ4_COMPONENT0_OTHER_REQUIREMENTS))
(assert (! (not patient_has_finding_of_testis_reaching_contralateral_internal_ring_without_vessel_division_now) :named REQ5_COMPONENT0_OTHER_REQUIREMENTS))
(assert (! (not patient_is_selected_for_single_stage_primary_orchidopexy_by_surgeon_now) :named REQ6_COMPONENT0_CAN_ALWAYS_GO_FROM_SATISFIED_TO_NOTSATISFIED))
