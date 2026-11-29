;; ===================== QUALIFIER LINKER =====================
;; Rule: add (qualifier => stem) only when BOTH are Bool; remove (stem => qualifier); drop ill-typed implications.
;; Added_aux=0 Removed_reverse=0 Removed_illtyped=0 Skipped_nonbool_pairs=0
;; =============================================================

;; Declarations/definitions (original + any auto-added Bool stems)
(declare-const patient_is_preterm_infant_now Bool)
(declare-const patient_gestational_age_at_birth_value_recorded_withunit_weeks Real)
(declare-const patient_requires_thermoregulatory_support_now Bool)
(declare-const patient_is_able_to_take_feeds_now Bool)
(declare-const patient_is_presumed_able_to_take_oral_feeds_inthefuture Bool)

;; Other kept assertions
(assert (! patient_is_preterm_infant_now :named REQ0_COMPONENT0_PRESCREEN_NOTES_MUST_COMPLETELY_SUFFICE))
(assert (! (and (>= patient_gestational_age_at_birth_value_recorded_withunit_weeks 26.0) (< patient_gestational_age_at_birth_value_recorded_withunit_weeks 35.0)) :named REQ0_COMPONENT1_OTHER_REQUIREMENTS))
(assert (! patient_requires_thermoregulatory_support_now :named REQ1_COMPONENT0_OTHER_REQUIREMENTS))
(assert (! patient_is_able_to_take_feeds_now :named REQ2_COMPONENT0_OTHER_REQUIREMENTS))
(assert (! patient_is_presumed_able_to_take_oral_feeds_inthefuture :named REQ3_COMPONENT0_OTHER_REQUIREMENTS))
