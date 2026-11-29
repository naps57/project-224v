;; ===================== QUALIFIER LINKER =====================
;; Rule: add (qualifier => stem) only when BOTH are Bool; remove (stem => qualifier); drop ill-typed implications.
;; Added_aux=0 Removed_reverse=0 Removed_illtyped=0 Skipped_nonbool_pairs=0
;; =============================================================

;; Declarations/definitions (original + any auto-added Bool stems)
(declare-const patient_age_value_recorded_now_in_years Real)
(declare-const patient_has_finding_of_healthy_now Bool)
(declare-const patient_sex_is_female_now Bool)
(declare-const patient_has_childbearing_potential_now Bool)

;; Other kept assertions
(assert (! true :named REQ0_COMPONENT0_OTHER_REQUIREMENTS))
(assert (! (and (>= patient_age_value_recorded_now_in_years 18.0) (<= patient_age_value_recorded_now_in_years 50.0)) :named REQ1_COMPONENT0_OTHER_REQUIREMENTS))
(assert (! true :named REQ2_COMPONENT0_OTHER_REQUIREMENTS))
(assert (! true :named REQ3_COMPONENT0_OTHER_REQUIREMENTS))
(assert (! true :named REQ4_COMPONENT0_OTHER_REQUIREMENTS))
(assert (! true :named REQ5_COMPONENT0_OTHER_REQUIREMENTS))
(assert (! patient_has_finding_of_healthy_now :named REQ6_COMPONENT0_OTHER_REQUIREMENTS))
(assert (! (not (and patient_sex_is_female_now patient_has_childbearing_potential_now)) :named REQ6_COMPONENT1_OTHER_REQUIREMENTS))
