;; ===================== QUALIFIER LINKER =====================
;; Rule: add (qualifier => stem) only when BOTH are Bool; remove (stem => qualifier); drop ill-typed implications.
;; Added_aux=1 Removed_reverse=0 Removed_illtyped=0 Skipped_nonbool_pairs=0
;; =============================================================

;; Declarations/definitions (original + any auto-added Bool stems)
(declare-const patient_sex_is_male_now Bool)
(declare-const patient_age_value_recorded_now_withunit_months Real)
(declare-const patient_has_diagnosis_of_undescended_testis_now@@unilateral_non_palpable Bool)
(declare-const patient_is_undergoing_diagnostic_laparoscopy_now Bool)
(declare-const patient_has_finding_of_abdominal_undescended_testis_at_laparoscopy_now Bool)
(declare-const patient_has_finding_of_fowler_stephens_orchiopexy_appropriate_now Bool)
(declare-const patient_has_diagnosis_of_undescended_testis_now Bool)

;; AUTO auxiliary (qualifier => stem) links [Bool→Bool]
(assert (! (=> patient_has_diagnosis_of_undescended_testis_now@@unilateral_non_palpable patient_has_diagnosis_of_undescended_testis_now) :named AUTO_AUXILIARY_QUAL_IMPLIES_STEM_0))

;; Other kept assertions
(assert (! patient_sex_is_male_now :named REQ0_COMPONENT0_OTHER_REQUIREMENTS))
(assert (! (and (>= patient_age_value_recorded_now_withunit_months 4.0) (<= patient_age_value_recorded_now_withunit_months 36.0)) :named REQ0_COMPONENT1_OTHER_REQUIREMENTS))
(assert (! patient_has_diagnosis_of_undescended_testis_now@@unilateral_non_palpable :named REQ1_COMPONENT0_PRESCREEN_NOTES_MUST_COMPLETELY_SUFFICE))
(assert (! patient_is_undergoing_diagnostic_laparoscopy_now :named REQ1_COMPONENT1_OTHER_REQUIREMENTS))
(assert (! patient_has_finding_of_abdominal_undescended_testis_at_laparoscopy_now :named REQ1_COMPONENT2_OTHER_REQUIREMENTS))
(assert (! patient_has_finding_of_fowler_stephens_orchiopexy_appropriate_now :named REQ1_COMPONENT3_OTHER_REQUIREMENTS))
