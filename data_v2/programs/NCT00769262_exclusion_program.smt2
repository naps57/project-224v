;; ===================== QUALIFIER LINKER =====================
;; Rule: add (qualifier => stem) only when BOTH are Bool; remove (stem => qualifier); drop ill-typed implications.
;; Added_aux=1 Removed_reverse=0 Removed_illtyped=0 Skipped_nonbool_pairs=0
;; =============================================================

;; Declarations/definitions (original + any auto-added Bool stems)
(declare-const patient_gestational_age_at_birth_value_recorded_withunit_weeks Real)
(declare-const patient_requires_thermoregulatory_support_now Bool)
(declare-const patient_is_unable_to_have_enteral_feeds_inthefuture Bool)
(declare-const patient_has_diagnosis_of_disorder_of_endocrine_system_now Bool)
(declare-const patient_has_finding_of_congenital_anomaly_now Bool)
(declare-const patient_has_finding_of_intraventricular_hemorrhage_grade_3_or_4_now Bool)
(declare-const patient_has_finding_of_neurologic_disability_now@@severe Bool)
(declare-const patient_requires_long_term_sedation_now Bool)
(declare-const patient_has_died_within_7_days_of_birth Bool)
(declare-const patient_has_finding_of_neurologic_disability_now Bool)

;; AUTO auxiliary (qualifier => stem) links [Bool→Bool]
(assert (! (=> patient_has_finding_of_neurologic_disability_now@@severe patient_has_finding_of_neurologic_disability_now) :named AUTO_AUXILIARY_QUAL_IMPLIES_STEM_0))

;; Other kept assertions
(assert (! (not (< patient_gestational_age_at_birth_value_recorded_withunit_weeks 26.0)) :named REQ0_COMPONENT0_OTHER_REQUIREMENTS))
(assert (! (not (>= patient_gestational_age_at_birth_value_recorded_withunit_weeks 35.0)) :named REQ1_COMPONENT0_OTHER_REQUIREMENTS))
(assert (! (not (not patient_requires_thermoregulatory_support_now)) :named REQ2_COMPONENT0_OTHER_REQUIREMENTS))
(assert (! (not patient_is_unable_to_have_enteral_feeds_inthefuture) :named REQ3_COMPONENT0_OTHER_REQUIREMENTS))
(assert (! (not patient_has_diagnosis_of_disorder_of_endocrine_system_now) :named REQ4_COMPONENT0_OTHER_REQUIREMENTS))
(assert (! (not patient_has_finding_of_congenital_anomaly_now) :named REQ5_COMPONENT0_OTHER_REQUIREMENTS))
(assert (! (not (or patient_has_finding_of_intraventricular_hemorrhage_grade_3_or_4_now patient_has_finding_of_neurologic_disability_now@@severe)) :named REQ6_COMPONENT0_OTHER_REQUIREMENTS))
(assert (! (not patient_requires_long_term_sedation_now) :named REQ7_COMPONENT0_OTHER_REQUIREMENTS))
(assert (! (not patient_has_died_within_7_days_of_birth) :named REQ8_COMPONENT0_OTHER_REQUIREMENTS))
