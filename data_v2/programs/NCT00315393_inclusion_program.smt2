;; ===================== QUALIFIER LINKER =====================
;; Rule: add (qualifier => stem) only when BOTH are Bool; remove (stem => qualifier); drop ill-typed implications.
;; Added_aux=0 Removed_reverse=0 Removed_illtyped=0 Skipped_nonbool_pairs=0
;; =============================================================

;; Declarations/definitions (original + any auto-added Bool stems)
(declare-const patient_has_diagnosis_of_granulomatosis_with_polyangiitis_now Bool)
(declare-const patient_has_diagnosis_of_microscopic_polyangiitis_now Bool)
(declare-const patient_number_of_modified_acr_criteria_for_granulomatosis_with_polyangiitis_met_value_recorded_now Int)
(declare-const patient_has_finding_of_nasal_or_oral_inflammation_now Bool)
(declare-const patient_has_finding_of_abnormal_chest_radiograph_with_nodules_infiltrates_or_cavities_now Bool)
(declare-const patient_has_finding_of_microhematuria_or_red_cell_casts_now Bool)
(declare-const patient_has_finding_of_granulomatous_inflammation_of_artery_on_biopsy_now Bool)
(declare-const patient_has_finding_of_antineutrophil_cytoplasmic_antibody_positive_now Bool)
(declare-const patient_has_finding_of_necrotizing_small_vessel_vasculitis_with_few_or_no_immune_deposits_now Bool)

;; Existing auxiliary assertions
(assert (! (= patient_number_of_modified_acr_criteria_for_granulomatosis_with_polyangiitis_met_value_recorded_now (+ (ite patient_has_finding_of_nasal_or_oral_inflammation_now 1 0) (ite patient_has_finding_of_abnormal_chest_radiograph_with_nodules_infiltrates_or_cavities_now 1 0) (ite patient_has_finding_of_microhematuria_or_red_cell_casts_now 1 0) (ite patient_has_finding_of_granulomatous_inflammation_of_artery_on_biopsy_now 1 0) (ite patient_has_finding_of_antineutrophil_cytoplasmic_antibody_positive_now 1 0))) :named REQ1_AUXILIARY0))

;; Other kept assertions
(assert (! (or patient_has_diagnosis_of_granulomatosis_with_polyangiitis_now patient_has_diagnosis_of_microscopic_polyangiitis_now) :named REQ0_COMPONENT0_PRESCREEN_NOTES_MUST_COMPLETELY_SUFFICE))
(assert (! (=> patient_has_diagnosis_of_granulomatosis_with_polyangiitis_now (>= patient_number_of_modified_acr_criteria_for_granulomatosis_with_polyangiitis_met_value_recorded_now 2)) :named REQ1_COMPONENT0_OTHER_REQUIREMENTS))
(assert (! true :named REQ2_COMPONENT0_OTHER_REQUIREMENTS))
(assert (! true :named REQ3_COMPONENT0_OTHER_REQUIREMENTS))
(assert (! true :named REQ4_COMPONENT0_OTHER_REQUIREMENTS))
(assert (! true :named REQ5_COMPONENT0_OTHER_REQUIREMENTS))
(assert (! true :named REQ6_COMPONENT0_OTHER_REQUIREMENTS))
(assert (! true :named REQ7_COMPONENT0_OTHER_REQUIREMENTS))
(assert (! (=> patient_has_diagnosis_of_microscopic_polyangiitis_now patient_has_finding_of_necrotizing_small_vessel_vasculitis_with_few_or_no_immune_deposits_now) :named REQ8_COMPONENT0_OTHER_REQUIREMENTS))
(assert (! true :named REQ9_COMPONENT0_OTHER_REQUIREMENTS))
(assert (! true :named REQ10_COMPONENT0_OTHER_REQUIREMENTS))
(assert (! true :named REQ11_COMPONENT0_OTHER_REQUIREMENTS))
