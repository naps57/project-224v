;; ===================== QUALIFIER LINKER =====================
;; Rule: add (qualifier => stem) only when BOTH are Bool; remove (stem => qualifier); drop ill-typed implications.
;; Added_aux=2 Removed_reverse=0 Removed_illtyped=0 Skipped_nonbool_pairs=0
;; =============================================================

;; Declarations/definitions (original + any auto-added Bool stems)
(declare-const patient_has_finding_of_healthy_now@@medically Bool)
(declare-const patient_age_value_recorded_now_in_years Real)
(declare-const patient_has_diagnosis_of_major_depressive_disorder_now@@primary_without_psychotic_features Bool)
(declare-const patient_is_undergoing_antidepressant_therapy_now Bool)
(declare-const patient_major_depressive_episode_duration_value_recorded_now_withunit_weeks Real)
(declare-const patient_has_finding_of_inadequate_response_to_antidepressant_now Bool)
(declare-const patient_has_diagnosis_of_major_depressive_disorder_now Bool)
(declare-const patient_has_finding_of_healthy_now Bool)

;; AUTO auxiliary (qualifier => stem) links [Bool→Bool]
(assert (! (=> patient_has_diagnosis_of_major_depressive_disorder_now@@primary_without_psychotic_features patient_has_diagnosis_of_major_depressive_disorder_now) :named AUTO_AUXILIARY_QUAL_IMPLIES_STEM_0))
(assert (! (=> patient_has_finding_of_healthy_now@@medically patient_has_finding_of_healthy_now) :named AUTO_AUXILIARY_QUAL_IMPLIES_STEM_1))

;; Other kept assertions
(assert (! patient_has_finding_of_healthy_now@@medically :named REQ0_COMPONENT0_OTHER_REQUIREMENTS))
(assert (! (and (>= patient_age_value_recorded_now_in_years 18.0) (<= patient_age_value_recorded_now_in_years 65.0)) :named REQ0_COMPONENT1_OTHER_REQUIREMENTS))
(assert (! patient_has_diagnosis_of_major_depressive_disorder_now@@primary_without_psychotic_features :named REQ1_COMPONENT0_PRESCREEN_NOTES_MUST_COMPLETELY_SUFFICE))
(assert (! patient_is_undergoing_antidepressant_therapy_now :named REQ2_COMPONENT0_PRESCREEN_NOTES_MUST_COMPLETELY_SUFFICE))
(assert (! (>= patient_major_depressive_episode_duration_value_recorded_now_withunit_weeks 8.0) :named REQ2_COMPONENT1_OTHER_REQUIREMENTS))
(assert (! patient_has_finding_of_inadequate_response_to_antidepressant_now :named REQ2_COMPONENT2_OTHER_REQUIREMENTS))
