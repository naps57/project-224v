;; ===================== QUALIFIER LINKER =====================
;; Rule: add (qualifier => stem) only when BOTH are Bool; remove (stem => qualifier); drop ill-typed implications.
;; Added_aux=3 Removed_reverse=0 Removed_illtyped=0 Skipped_nonbool_pairs=0
;; =============================================================

;; Declarations/definitions (original + any auto-added Bool stems)
(declare-const patient_sex_is_female_now Bool)
(declare-const patient_age_value_recorded_now_in_years Real)
(declare-const patient_has_diagnosis_of_cervical_intraepithelial_neoplasia_grade_2_or_3_now@@hpv_16_or_18_associated Bool)
(declare-const patient_has_diagnosis_of_cervical_intraepithelial_neoplasia_grade_2_or_3_now@@biopsy_within_10_weeks Bool)
(declare-const patient_has_diagnosis_of_cervical_intraepithelial_neoplasia_grade_2_or_3_now@@lesion_less_than_50_percent_of_cervix Bool)
(declare-const patient_has_finding_of_invasive_cervical_cancer_now Bool)
(declare-const patient_has_finding_of_satisfactory_colposcopy_now Bool)
(declare-const patient_has_finding_of_healthy_now Bool)
(declare-const patient_has_diagnosis_of_cervical_intraepithelial_neoplasia_grade_2_or_3_now Bool)

;; AUTO auxiliary (qualifier => stem) links [Bool→Bool]
(assert (! (=> patient_has_diagnosis_of_cervical_intraepithelial_neoplasia_grade_2_or_3_now@@biopsy_within_10_weeks patient_has_diagnosis_of_cervical_intraepithelial_neoplasia_grade_2_or_3_now) :named AUTO_AUXILIARY_QUAL_IMPLIES_STEM_0))
(assert (! (=> patient_has_diagnosis_of_cervical_intraepithelial_neoplasia_grade_2_or_3_now@@hpv_16_or_18_associated patient_has_diagnosis_of_cervical_intraepithelial_neoplasia_grade_2_or_3_now) :named AUTO_AUXILIARY_QUAL_IMPLIES_STEM_1))
(assert (! (=> patient_has_diagnosis_of_cervical_intraepithelial_neoplasia_grade_2_or_3_now@@lesion_less_than_50_percent_of_cervix patient_has_diagnosis_of_cervical_intraepithelial_neoplasia_grade_2_or_3_now) :named AUTO_AUXILIARY_QUAL_IMPLIES_STEM_2))

;; Other kept assertions
(assert (! patient_sex_is_female_now :named REQ0_COMPONENT0_PRESCREEN_NOTES_MUST_COMPLETELY_SUFFICE))
(assert (! (and (>= patient_age_value_recorded_now_in_years 18.0) (<= patient_age_value_recorded_now_in_years 60.0)) :named REQ0_COMPONENT1_OTHER_REQUIREMENTS))
(assert (! patient_has_diagnosis_of_cervical_intraepithelial_neoplasia_grade_2_or_3_now@@hpv_16_or_18_associated :named REQ1_COMPONENT0_PRESCREEN_NOTES_MUST_COMPLETELY_SUFFICE))
(assert (! patient_has_diagnosis_of_cervical_intraepithelial_neoplasia_grade_2_or_3_now@@biopsy_within_10_weeks :named REQ1_COMPONENT1_OTHER_REQUIREMENTS))
(assert (! patient_has_diagnosis_of_cervical_intraepithelial_neoplasia_grade_2_or_3_now@@lesion_less_than_50_percent_of_cervix :named REQ1_COMPONENT2_OTHER_REQUIREMENTS))
(assert (! (not patient_has_finding_of_invasive_cervical_cancer_now) :named REQ1_COMPONENT3_OTHER_REQUIREMENTS))
(assert (! patient_has_finding_of_satisfactory_colposcopy_now :named REQ2_COMPONENT0_OTHER_REQUIREMENTS))
(assert (! patient_has_finding_of_healthy_now :named REQ3_COMPONENT0_OTHER_REQUIREMENTS))
