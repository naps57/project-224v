;; ===================== QUALIFIER LINKER =====================
;; Rule: add (qualifier => stem) only when BOTH are Bool; remove (stem => qualifier); drop ill-typed implications.
;; Added_aux=0 Removed_reverse=0 Removed_illtyped=0 Skipped_nonbool_pairs=0
;; =============================================================

;; Declarations/definitions (original + any auto-added Bool stems)
(declare-const patient_respiratory_rate_value_recorded_now_withunit_per_minute Real)
(declare-const patient_arterial_paco2_value_recorded_now_withunit_mm_hg Real)
(declare-const patient_arterial_ph_value_recorded_now Real)
(declare-const patient_pao2_fio2_ratio_value_recorded_now Real)
(declare-const patient_has_finding_of_accessory_muscle_use_or_paradoxical_respiration_now Bool)

;; Other kept assertions
(assert (! (> patient_respiratory_rate_value_recorded_now_withunit_per_minute 30.0) :named REQ0_COMPONENT0_OTHER_REQUIREMENTS))
(assert (! (> patient_arterial_paco2_value_recorded_now_withunit_mm_hg 45.0) :named REQ1_COMPONENT0_OTHER_REQUIREMENTS))
(assert (! (< patient_arterial_ph_value_recorded_now 7.35) :named REQ1_COMPONENT1_OTHER_REQUIREMENTS))
(assert (! (< patient_pao2_fio2_ratio_value_recorded_now 300.0) :named REQ2_COMPONENT0_OTHER_REQUIREMENTS))
(assert (! patient_has_finding_of_accessory_muscle_use_or_paradoxical_respiration_now :named REQ3_COMPONENT0_OTHER_REQUIREMENTS))
