;; ===================== QUALIFIER LINKER =====================
;; Rule: add (qualifier => stem) only when BOTH are Bool; remove (stem => qualifier); drop ill-typed implications.
;; Added_aux=2 Removed_reverse=0 Removed_illtyped=0 Skipped_nonbool_pairs=0
;; =============================================================

;; Declarations/definitions (original + any auto-added Bool stems)
(declare-const patient_age_value_recorded_now_in_years Real)
(declare-const patient_has_diagnosis_of_myasthenia_gravis_now Bool)
(declare-const patient_has_finding_of_fatigable_weakness_of_ocular_oropharyngeal_or_limb_muscles_now Bool)
(declare-const patient_acetylcholine_receptor_binding_antibody_value_recorded_now_withunit_nmol_per_l Real)
(declare-const patient_has_undergone_thymectomy_inthepast1years Bool)
(declare-const patient_is_taking_anticholinesterase_now@@constant_dose_for_2_weeks Bool)
(declare-const patient_is_taking_anticholinesterase_now Bool)
(declare-const patient_is_taking_prednisone_containing_product_now Bool)
(declare-const patient_is_taking_prednisone_containing_product_now@@stable_dose_for_4_weeks Bool)

;; AUTO auxiliary (qualifier => stem) links [Bool→Bool]
(assert (! (=> patient_is_taking_anticholinesterase_now@@constant_dose_for_2_weeks patient_is_taking_anticholinesterase_now) :named AUTO_AUXILIARY_QUAL_IMPLIES_STEM_0))
(assert (! (=> patient_is_taking_prednisone_containing_product_now@@stable_dose_for_4_weeks patient_is_taking_prednisone_containing_product_now) :named AUTO_AUXILIARY_QUAL_IMPLIES_STEM_1))

;; Other kept assertions
(assert (! (and (>= patient_age_value_recorded_now_in_years 18.0) (<= patient_age_value_recorded_now_in_years 80.0)) :named REQ0_COMPONENT0_OTHER_REQUIREMENTS))
(assert (! patient_has_diagnosis_of_myasthenia_gravis_now :named REQ1_COMPONENT0_PRESCREEN_NOTES_MUST_COMPLETELY_SUFFICE))
(assert (! patient_has_finding_of_fatigable_weakness_of_ocular_oropharyngeal_or_limb_muscles_now :named REQ1_COMPONENT1_OTHER_REQUIREMENTS))
(assert (! (>= patient_acetylcholine_receptor_binding_antibody_value_recorded_now_withunit_nmol_per_l 0.4) :named REQ1_COMPONENT2_OTHER_REQUIREMENTS))
(assert (! (not patient_has_undergone_thymectomy_inthepast1years) :named REQ4_COMPONENT0_OTHER_REQUIREMENTS))
(assert (! (=> patient_is_taking_anticholinesterase_now patient_is_taking_anticholinesterase_now@@constant_dose_for_2_weeks) :named REQ5_COMPONENT0_OTHER_REQUIREMENTS))
(assert (! (=> patient_is_taking_prednisone_containing_product_now patient_is_taking_prednisone_containing_product_now@@stable_dose_for_4_weeks) :named REQ6_COMPONENT0_OTHER_REQUIREMENTS))
