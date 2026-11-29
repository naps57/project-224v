;; ===================== QUALIFIER LINKER =====================
;; Rule: add (qualifier => stem) only when BOTH are Bool; remove (stem => qualifier); drop ill-typed implications.
;; Added_aux=2 Removed_reverse=0 Removed_illtyped=0 Skipped_nonbool_pairs=0
;; =============================================================

;; Declarations/definitions (original + any auto-added Bool stems)
(declare-const patient_has_diagnosis_of_substance_dependence_inthepast6months Bool)
(declare-const patient_has_finding_of_substance_abuse_inthepast1months Bool)
(declare-const patient_has_finding_of_medical_or_neurologic_illness_now@@major_unstable Bool)
(declare-const patient_has_finding_of_seizure_inthehistory Bool)
(declare-const patient_has_finding_of_suicidal_or_homicidal_ideation_now@@acute Bool)
(declare-const patient_is_pregnant_now Bool)
(declare-const patient_has_metal_implant_now Bool)
(declare-const patient_has_undergone_psychosurgery_inthehistory Bool)
(declare-const patient_has_diagnosis_of_borderline_personality_disorder_now Bool)
(declare-const patient_has_diagnosis_of_antisocial_personality_disorder_now Bool)
(declare-const patient_lorazepam_equivalent_daily_dose_value_recorded_inthepast4weeks_withunit_mg Real)
(declare-const patient_has_undergone_electroconvulsive_therapy_in_current_episode Bool)
(declare-const patient_has_finding_of_medical_or_neurologic_illness_now Bool)
(declare-const patient_has_finding_of_suicidal_or_homicidal_ideation_now Bool)

;; AUTO auxiliary (qualifier => stem) links [Bool→Bool]
(assert (! (=> patient_has_finding_of_medical_or_neurologic_illness_now@@major_unstable patient_has_finding_of_medical_or_neurologic_illness_now) :named AUTO_AUXILIARY_QUAL_IMPLIES_STEM_0))
(assert (! (=> patient_has_finding_of_suicidal_or_homicidal_ideation_now@@acute patient_has_finding_of_suicidal_or_homicidal_ideation_now) :named AUTO_AUXILIARY_QUAL_IMPLIES_STEM_1))

;; Other kept assertions
(assert (! (not (or patient_has_diagnosis_of_substance_dependence_inthepast6months patient_has_finding_of_substance_abuse_inthepast1months)) :named REQ0_COMPONENT0_OTHER_REQUIREMENTS))
(assert (! (not patient_has_finding_of_medical_or_neurologic_illness_now@@major_unstable) :named REQ1_COMPONENT0_OTHER_REQUIREMENTS))
(assert (! (not patient_has_finding_of_seizure_inthehistory) :named REQ2_COMPONENT0_OTHER_REQUIREMENTS))
(assert (! (not patient_has_finding_of_suicidal_or_homicidal_ideation_now@@acute) :named REQ3_COMPONENT0_OTHER_REQUIREMENTS))
(assert (! (not patient_is_pregnant_now) :named REQ4_COMPONENT0_OTHER_REQUIREMENTS))
(assert (! (not patient_has_metal_implant_now) :named REQ5_COMPONENT0_OTHER_REQUIREMENTS))
(assert (! (not patient_has_undergone_psychosurgery_inthehistory) :named REQ6_COMPONENT0_OTHER_REQUIREMENTS))
(assert (! (not (or patient_has_diagnosis_of_borderline_personality_disorder_now patient_has_diagnosis_of_antisocial_personality_disorder_now)) :named REQ7_COMPONENT0_OTHER_REQUIREMENTS))
(assert (! (not (> patient_lorazepam_equivalent_daily_dose_value_recorded_inthepast4weeks_withunit_mg 2.0)) :named REQ8_COMPONENT0_OTHER_REQUIREMENTS))
(assert (! (not patient_has_undergone_electroconvulsive_therapy_in_current_episode) :named REQ9_COMPONENT0_OTHER_REQUIREMENTS))
