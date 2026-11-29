;; ===================== QUALIFIER LINKER =====================
;; Rule: add (qualifier => stem) only when BOTH are Bool; remove (stem => qualifier); drop ill-typed implications.
;; Added_aux=0 Removed_reverse=0 Removed_illtyped=0 Skipped_nonbool_pairs=0
;; =============================================================

;; Declarations/definitions (original + any auto-added Bool stems)
(declare-const patient_is_unable_to_sign_informed_consent_and_participate_in_all_procedures_now Bool)
(declare-const patient_mini_mental_state_examination_score_value_recorded_now Real)
(declare-const patient_is_pregnant_now Bool)

;; Other kept assertions
(assert (! (not patient_is_unable_to_sign_informed_consent_and_participate_in_all_procedures_now) :named REQ0_COMPONENT0_OTHER_REQUIREMENTS))
(assert (! (not (< patient_mini_mental_state_examination_score_value_recorded_now 25.0)) :named REQ1_COMPONENT0_OTHER_REQUIREMENTS))
(assert (! (not patient_is_pregnant_now) :named REQ2_COMPONENT0_OTHER_REQUIREMENTS))
