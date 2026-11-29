;; ===================== QUALIFIER LINKER =====================
;; Rule: add (qualifier => stem) only when BOTH are Bool; remove (stem => qualifier); drop ill-typed implications.
;; Added_aux=2 Removed_reverse=0 Removed_illtyped=0 Skipped_nonbool_pairs=0
;; =============================================================

;; Declarations/definitions (original + any auto-added Bool stems)
(declare-const patient_has_finding_of_healthy_now@@determined_by_medical_history Bool)
(declare-const patient_age_value_recorded_now_in_years Real)
(declare-const patient_sex_is_female_now Bool)
(declare-const patient_is_postmenopausal_now@@for_at_least_1_year Bool)
(declare-const patient_is_surgically_sterile_now Bool)
(declare-const patient_has_negative_pregnancy_test_inthepast24hours Bool)
(declare-const patient_has_finding_of_healthy_now Bool)
(declare-const patient_is_postmenopausal_now Bool)

;; AUTO auxiliary (qualifier => stem) links [Bool→Bool]
(assert (! (=> patient_has_finding_of_healthy_now@@determined_by_medical_history patient_has_finding_of_healthy_now) :named AUTO_AUXILIARY_QUAL_IMPLIES_STEM_0))
(assert (! (=> patient_is_postmenopausal_now@@for_at_least_1_year patient_is_postmenopausal_now) :named AUTO_AUXILIARY_QUAL_IMPLIES_STEM_1))

;; Other kept assertions
(assert (! patient_has_finding_of_healthy_now@@determined_by_medical_history :named REQ0_COMPONENT0_OTHER_REQUIREMENTS))
(assert (! (and (> patient_age_value_recorded_now_in_years 18.0) (< patient_age_value_recorded_now_in_years 65.0)) :named REQ1_COMPONENT0_OTHER_REQUIREMENTS))
(assert (! (=> (and patient_sex_is_female_now (not patient_is_postmenopausal_now@@for_at_least_1_year) (not patient_is_surgically_sterile_now)) patient_has_negative_pregnancy_test_inthepast24hours) :named REQ4_COMPONENT0_OTHER_REQUIREMENTS))
