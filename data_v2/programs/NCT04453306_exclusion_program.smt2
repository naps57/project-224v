;; ===================== QUALIFIER LINKER =====================
;; Rule: add (qualifier => stem) only when BOTH are Bool; remove (stem => qualifier); drop ill-typed implications.
;; Added_aux=0 Removed_reverse=0 Removed_illtyped=0 Skipped_nonbool_pairs=0
;; =============================================================

;; Declarations/definitions (original + any auto-added Bool stems)
(declare-const patient_systolic_blood_pressure_value_recorded_now_withunit_mm_hg Real)
(declare-const patient_diastolic_blood_pressure_value_recorded_now_withunit_mm_hg Real)
(declare-const patient_is_pregnant_now Bool)
(declare-const patient_is_breastfeeding_now Bool)
(declare-const patient_is_taking_sulfonylurea_or_insulin_now Bool)
(declare-const patient_has_allergy_or_intolerance_to_topiramate_now Bool)

;; Other kept assertions
(assert (! (not (or (>= patient_systolic_blood_pressure_value_recorded_now_withunit_mm_hg 180.0) (>= patient_diastolic_blood_pressure_value_recorded_now_withunit_mm_hg 100.0))) :named REQ0_COMPONENT0_OTHER_REQUIREMENTS))
(assert (! (not (or patient_is_pregnant_now patient_is_breastfeeding_now)) :named REQ1_COMPONENT0_OTHER_REQUIREMENTS))
(assert (! (not patient_is_taking_sulfonylurea_or_insulin_now) :named REQ2_COMPONENT0_OTHER_REQUIREMENTS))
(assert (! (not patient_has_allergy_or_intolerance_to_topiramate_now) :named REQ3_COMPONENT0_OTHER_REQUIREMENTS))
