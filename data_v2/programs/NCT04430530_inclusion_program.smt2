;; ===================== QUALIFIER LINKER =====================
;; Rule: add (qualifier => stem) only when BOTH are Bool; remove (stem => qualifier); drop ill-typed implications.
;; Added_aux=1 Removed_reverse=0 Removed_illtyped=0 Skipped_nonbool_pairs=0
;; =============================================================

;; Declarations/definitions (original + any auto-added Bool stems)
(declare-const patient_age_value_recorded_now_withunit_months Real)
(declare-const patient_has_diagnosis_of_b_cell_malignancy_now@@relapsed_after_anti_cd19_immunotherapy Bool)
(declare-const patient_has_finding_of_malignant_b_cells_expressing_cd22_cd123_cd38_cd10_or_cd20_now Bool)
(declare-const patient_karnofsky_performance_status_value_recorded_now Real)
(declare-const patient_expected_survival_value_recorded_now_withunit_months Real)
(declare-const patient_hemoglobin_value_recorded_now_withunit_g_per_l Real)
(declare-const patient_has_contraindication_to_blood_cell_collection_now Bool)
(declare-const patient_has_diagnosis_of_b_cell_malignancy_now Bool)

;; AUTO auxiliary (qualifier => stem) links [Bool→Bool]
(assert (! (=> patient_has_diagnosis_of_b_cell_malignancy_now@@relapsed_after_anti_cd19_immunotherapy patient_has_diagnosis_of_b_cell_malignancy_now) :named AUTO_AUXILIARY_QUAL_IMPLIES_STEM_0))

;; Other kept assertions
(assert (! (> patient_age_value_recorded_now_withunit_months 6.0) :named REQ0_COMPONENT0_OTHER_REQUIREMENTS))
(assert (! patient_has_diagnosis_of_b_cell_malignancy_now@@relapsed_after_anti_cd19_immunotherapy :named REQ1_COMPONENT0_PRESCREEN_NOTES_MUST_COMPLETELY_SUFFICE))
(assert (! patient_has_finding_of_malignant_b_cells_expressing_cd22_cd123_cd38_cd10_or_cd20_now :named REQ2_COMPONENT0_OTHER_REQUIREMENTS))
(assert (! (> patient_karnofsky_performance_status_value_recorded_now 80.0) :named REQ3_COMPONENT0_OTHER_REQUIREMENTS))
(assert (! (> patient_expected_survival_value_recorded_now_withunit_months 1.0) :named REQ3_COMPONENT1_OTHER_REQUIREMENTS))
(assert (! (> patient_hemoglobin_value_recorded_now_withunit_g_per_l 80.0) :named REQ4_COMPONENT0_OTHER_REQUIREMENTS))
(assert (! (not patient_has_contraindication_to_blood_cell_collection_now) :named REQ5_COMPONENT0_OTHER_REQUIREMENTS))
