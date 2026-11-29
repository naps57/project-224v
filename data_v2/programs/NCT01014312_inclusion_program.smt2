;; ===================== QUALIFIER LINKER =====================
;; Rule: add (qualifier => stem) only when BOTH are Bool; remove (stem => qualifier); drop ill-typed implications.
;; Added_aux=1 Removed_reverse=0 Removed_illtyped=0 Skipped_nonbool_pairs=0
;; =============================================================

;; Declarations/definitions (original + any auto-added Bool stems)
(declare-const patient_age_value_recorded_now_in_years Real)
(declare-const patient_has_diagnosis_of_major_depressive_disorder_now@@unipolar Bool)
(declare-const patient_madrs_score_value_recorded_now Real)
(declare-const patient_cane_score_value_recorded_now Real)
(declare-const patient_has_capacity_to_provide_written_consent_now Bool)
(declare-const patient_has_working_knowledge_of_english_now Bool)
(declare-const patient_has_diagnosis_of_major_depressive_disorder_now Bool)

;; AUTO auxiliary (qualifier => stem) links [Bool→Bool]
(assert (! (=> patient_has_diagnosis_of_major_depressive_disorder_now@@unipolar patient_has_diagnosis_of_major_depressive_disorder_now) :named AUTO_AUXILIARY_QUAL_IMPLIES_STEM_0))

;; Other kept assertions
(assert (! (>= patient_age_value_recorded_now_in_years 60.0) :named REQ0_COMPONENT0_OTHER_REQUIREMENTS))
(assert (! patient_has_diagnosis_of_major_depressive_disorder_now@@unipolar :named REQ1_COMPONENT0_PRESCREEN_NOTES_MUST_COMPLETELY_SUFFICE))
(assert (! (>= patient_madrs_score_value_recorded_now 18.0) :named REQ2_COMPONENT0_OTHER_REQUIREMENTS))
(assert (! (> patient_cane_score_value_recorded_now 0.0) :named REQ3_COMPONENT0_OTHER_REQUIREMENTS))
(assert (! patient_has_capacity_to_provide_written_consent_now :named REQ4_COMPONENT0_OTHER_REQUIREMENTS))
(assert (! patient_has_working_knowledge_of_english_now :named REQ5_COMPONENT0_OTHER_REQUIREMENTS))
