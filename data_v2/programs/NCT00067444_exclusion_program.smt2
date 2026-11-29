;; ===================== QUALIFIER LINKER =====================
;; Rule: add (qualifier => stem) only when BOTH are Bool; remove (stem => qualifier); drop ill-typed implications.
;; Added_aux=0 Removed_reverse=0 Removed_illtyped=0 Skipped_nonbool_pairs=0
;; =============================================================

;; Declarations/definitions (original + any auto-added Bool stems)
(declare-const patient_has_primary_diagnosis_other_than_major_depressive_disorder_now Bool)
(declare-const patient_has_diagnosis_of_schizophrenia_inthehistory Bool)
(declare-const patient_has_diagnosis_of_schizoaffective_disorder_inthehistory Bool)
(declare-const patient_has_diagnosis_of_bipolar_disorder_inthehistory Bool)
(declare-const patient_has_diagnosis_of_dementia_inthehistory Bool)
(declare-const patient_has_finding_of_brief_depressive_episode_inthehistory Bool)
(declare-const patient_has_undergone_psychotherapy_inthepast12weeks Bool)
(declare-const patient_has_finding_of_suicidal_thoughts_now Bool)
(declare-const patient_has_undergone_electroconvulsive_therapy_inthepast6months Bool)
(declare-const patient_has_undergone_transcranial_magnetic_stimulation_inthepast6months Bool)
(declare-const patient_has_diagnosis_of_seizure_disorder_inthehistory Bool)

;; Other kept assertions
(assert (! (not patient_has_primary_diagnosis_other_than_major_depressive_disorder_now) :named REQ0_COMPONENT0_OTHER_REQUIREMENTS))
(assert (! (not (or patient_has_diagnosis_of_schizophrenia_inthehistory patient_has_diagnosis_of_schizoaffective_disorder_inthehistory patient_has_diagnosis_of_bipolar_disorder_inthehistory patient_has_diagnosis_of_dementia_inthehistory)) :named REQ1_COMPONENT0_OTHER_REQUIREMENTS))
(assert (! (not patient_has_finding_of_brief_depressive_episode_inthehistory) :named REQ2_COMPONENT0_OTHER_REQUIREMENTS))
(assert (! (not patient_has_undergone_psychotherapy_inthepast12weeks) :named REQ3_COMPONENT0_OTHER_REQUIREMENTS))
(assert (! (not patient_has_finding_of_suicidal_thoughts_now) :named REQ4_COMPONENT0_OTHER_REQUIREMENTS))
(assert (! (not (or patient_has_undergone_electroconvulsive_therapy_inthepast6months patient_has_undergone_transcranial_magnetic_stimulation_inthepast6months)) :named REQ5_COMPONENT0_OTHER_REQUIREMENTS))
(assert (! (not patient_has_diagnosis_of_seizure_disorder_inthehistory) :named REQ6_COMPONENT0_OTHER_REQUIREMENTS))
