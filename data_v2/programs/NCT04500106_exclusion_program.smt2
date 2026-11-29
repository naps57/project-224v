;; ===================== QUALIFIER LINKER =====================
;; Rule: add (qualifier => stem) only when BOTH are Bool; remove (stem => qualifier); drop ill-typed implications.
;; Added_aux=0 Removed_reverse=0 Removed_illtyped=0 Skipped_nonbool_pairs=0
;; =============================================================

;; Declarations/definitions (original + any auto-added Bool stems)
(declare-const patient_has_contraindication_to_lcig_now Bool)
(declare-const patient_lacks_caregiver_support_now Bool)
(declare-const patient_is_participating_in_another_interventional_trial_now Bool)
(declare-const patient_lacks_motivation_or_language_skills_for_questionnaires_now Bool)

;; Other kept assertions
(assert (! (not patient_has_contraindication_to_lcig_now) :named REQ0_COMPONENT0_OTHER_REQUIREMENTS))
(assert (! (not patient_lacks_caregiver_support_now) :named REQ1_COMPONENT0_OTHER_REQUIREMENTS))
(assert (! (not patient_is_participating_in_another_interventional_trial_now) :named REQ2_COMPONENT0_OTHER_REQUIREMENTS))
(assert (! (not patient_lacks_motivation_or_language_skills_for_questionnaires_now) :named REQ3_COMPONENT0_OTHER_REQUIREMENTS))
