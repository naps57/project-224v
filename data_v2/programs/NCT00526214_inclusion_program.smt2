;; ===================== QUALIFIER LINKER =====================
;; Rule: add (qualifier => stem) only when BOTH are Bool; remove (stem => qualifier); drop ill-typed implications.
;; Added_aux=3 Removed_reverse=0 Removed_illtyped=0 Skipped_nonbool_pairs=0
;; =============================================================

;; Declarations/definitions (original + any auto-added Bool stems)
(declare-const patient_has_diagnosis_of_intracerebral_hemorrhage_now@@spontaneous Bool)
(declare-const patient_has_diagnosis_of_intracerebral_hemorrhage_now@@documented_by_computed_tomography_within_24_hours_of_symptom_onset Bool)
(declare-const patient_has_diagnosis_of_intracerebral_hemorrhage_now@@supratentorial Bool)
(declare-const patient_age_value_recorded_now_in_years Real)
(declare-const patient_has_diagnosis_of_intracerebral_hemorrhage_now Bool)

;; AUTO auxiliary (qualifier => stem) links [Bool→Bool]
(assert (! (=> patient_has_diagnosis_of_intracerebral_hemorrhage_now@@documented_by_computed_tomography_within_24_hours_of_symptom_onset patient_has_diagnosis_of_intracerebral_hemorrhage_now) :named AUTO_AUXILIARY_QUAL_IMPLIES_STEM_0))
(assert (! (=> patient_has_diagnosis_of_intracerebral_hemorrhage_now@@spontaneous patient_has_diagnosis_of_intracerebral_hemorrhage_now) :named AUTO_AUXILIARY_QUAL_IMPLIES_STEM_1))
(assert (! (=> patient_has_diagnosis_of_intracerebral_hemorrhage_now@@supratentorial patient_has_diagnosis_of_intracerebral_hemorrhage_now) :named AUTO_AUXILIARY_QUAL_IMPLIES_STEM_2))

;; Other kept assertions
(assert (! patient_has_diagnosis_of_intracerebral_hemorrhage_now@@spontaneous :named REQ0_COMPONENT0_PRESCREEN_NOTES_MUST_COMPLETELY_SUFFICE))
(assert (! patient_has_diagnosis_of_intracerebral_hemorrhage_now@@documented_by_computed_tomography_within_24_hours_of_symptom_onset :named REQ0_COMPONENT1_OTHER_REQUIREMENTS))
(assert (! patient_has_diagnosis_of_intracerebral_hemorrhage_now@@supratentorial :named REQ1_COMPONENT0_OTHER_REQUIREMENTS))
(assert (! (> patient_age_value_recorded_now_in_years 17.0) :named REQ2_COMPONENT0_OTHER_REQUIREMENTS))
