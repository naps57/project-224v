;; ===================== QUALIFIER LINKER =====================
;; Rule: add (qualifier => stem) only when BOTH are Bool; remove (stem => qualifier); drop ill-typed implications.
;; Added_aux=0 Removed_reverse=0 Removed_illtyped=0 Skipped_nonbool_pairs=0
;; =============================================================

;; Declarations/definitions (original + any auto-added Bool stems)
(declare-const patient_sex_is_female_now Bool)
(declare-const patient_has_finding_of_cervical_pathology_requiring_endocervical_curettage_now Bool)
(declare-const patient_has_finding_of_atypical_glandular_cells_with_positive_hpv_test_now Bool)
(declare-const patient_has_finding_of_asc_h_lsil_or_ascus_hpv_positive_smear_with_noncontributive_colposcopy_now Bool)

;; Existing auxiliary assertions
(assert (! (=> (or patient_has_finding_of_atypical_glandular_cells_with_positive_hpv_test_now patient_has_finding_of_asc_h_lsil_or_ascus_hpv_positive_smear_with_noncontributive_colposcopy_now) patient_has_finding_of_cervical_pathology_requiring_endocervical_curettage_now) :named REQ0_AUXILIARY0))

;; Other kept assertions
(assert (! patient_sex_is_female_now :named REQ0_COMPONENT0_OTHER_REQUIREMENTS))
(assert (! patient_has_finding_of_cervical_pathology_requiring_endocervical_curettage_now :named REQ0_COMPONENT1_PRESCREEN_NOTES_MUST_COMPLETELY_SUFFICE))
(assert (! (or patient_has_finding_of_atypical_glandular_cells_with_positive_hpv_test_now patient_has_finding_of_asc_h_lsil_or_ascus_hpv_positive_smear_with_noncontributive_colposcopy_now) :named REQ1_COMPONENT0_OTHER_REQUIREMENTS))
(assert (! true :named REQ2_COMPONENT0_OTHER_REQUIREMENTS))
