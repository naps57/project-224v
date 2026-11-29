;; ===================== QUALIFIER LINKER =====================
;; Rule: add (qualifier => stem) only when BOTH are Bool; remove (stem => qualifier); drop ill-typed implications.
;; Added_aux=2 Removed_reverse=0 Removed_illtyped=0 Skipped_nonbool_pairs=0
;; =============================================================

;; Declarations/definitions (original + any auto-added Bool stems)
(declare-const patient_age_value_recorded_now_in_years Real)
(declare-const patient_has_diagnosis_of_parkinson_disease_now@@based_on_characteristic_clinical_history_and_neurological_findings Bool)
(declare-const patient_has_diagnosis_of_parkinson_disease_now@@relatively_advanced Bool)
(declare-const patient_has_finding_of_peak_dose_dyskinesia_now Bool)
(declare-const patient_has_finding_of_wearing_off_phenomenon_now Bool)
(declare-const patient_has_diagnosis_of_parkinson_disease_now Bool)

;; AUTO auxiliary (qualifier => stem) links [Bool→Bool]
(assert (! (=> patient_has_diagnosis_of_parkinson_disease_now@@based_on_characteristic_clinical_history_and_neurological_findings patient_has_diagnosis_of_parkinson_disease_now) :named AUTO_AUXILIARY_QUAL_IMPLIES_STEM_0))
(assert (! (=> patient_has_diagnosis_of_parkinson_disease_now@@relatively_advanced patient_has_diagnosis_of_parkinson_disease_now) :named AUTO_AUXILIARY_QUAL_IMPLIES_STEM_1))

;; Other kept assertions
(assert (! true :named REQ0_COMPONENT0_OTHER_REQUIREMENTS))
(assert (! (and (>= patient_age_value_recorded_now_in_years 30.0) (<= patient_age_value_recorded_now_in_years 80.0)) :named REQ1_COMPONENT0_OTHER_REQUIREMENTS))
(assert (! patient_has_diagnosis_of_parkinson_disease_now@@based_on_characteristic_clinical_history_and_neurological_findings :named REQ2_COMPONENT0_PRESCREEN_NOTES_MUST_COMPLETELY_SUFFICE))
(assert (! patient_has_diagnosis_of_parkinson_disease_now@@relatively_advanced :named REQ3_COMPONENT0_OTHER_REQUIREMENTS))
(assert (! patient_has_finding_of_peak_dose_dyskinesia_now :named REQ3_COMPONENT1_PRESCREEN_NOTES_MUST_COMPLETELY_SUFFICE))
(assert (! patient_has_finding_of_wearing_off_phenomenon_now :named REQ3_COMPONENT2_OTHER_REQUIREMENTS))
