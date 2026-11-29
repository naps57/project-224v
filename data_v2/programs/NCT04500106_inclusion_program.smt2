;; ===================== QUALIFIER LINKER =====================
;; Rule: add (qualifier => stem) only when BOTH are Bool; remove (stem => qualifier); drop ill-typed implications.
;; Added_aux=0 Removed_reverse=0 Removed_illtyped=0 Skipped_nonbool_pairs=0
;; =============================================================

;; Declarations/definitions (original + any auto-added Bool stems)
(declare-const patient_has_diagnosis_of_parkinson_disease_now Bool)
(declare-const patient_is_eligible_for_levodopa_carbidopa_intestinal_gel_therapy_now Bool)
(declare-const patient_has_completed_lcig_titration_with_peg_j_and_discharge_now Bool)
(declare-const patient_has_investigator_decision_to_treat_with_lcig_now Bool)
(declare-const patient_owns_videoconferencing_device_now Bool)
(declare-const patient_is_able_to_use_video_functionality_now Bool)

;; Existing auxiliary assertions
(assert (! (=> patient_is_eligible_for_levodopa_carbidopa_intestinal_gel_therapy_now patient_has_diagnosis_of_parkinson_disease_now) :named REQ0_AUXILIARY0))

;; Other kept assertions
(assert (! patient_is_eligible_for_levodopa_carbidopa_intestinal_gel_therapy_now :named REQ0_COMPONENT0_PRESCREEN_NOTES_MUST_COMPLETELY_SUFFICE))
(assert (! patient_has_completed_lcig_titration_with_peg_j_and_discharge_now :named REQ1_COMPONENT0_OTHER_REQUIREMENTS))
(assert (! patient_has_investigator_decision_to_treat_with_lcig_now :named REQ2_COMPONENT0_OTHER_REQUIREMENTS))
(assert (! patient_owns_videoconferencing_device_now :named REQ3_COMPONENT0_OTHER_REQUIREMENTS))
(assert (! patient_is_able_to_use_video_functionality_now :named REQ4_COMPONENT0_OTHER_REQUIREMENTS))
