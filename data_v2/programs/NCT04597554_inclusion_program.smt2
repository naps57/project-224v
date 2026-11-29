;; ===================== QUALIFIER LINKER =====================
;; Rule: add (qualifier => stem) only when BOTH are Bool; remove (stem => qualifier); drop ill-typed implications.
;; Added_aux=4 Removed_reverse=0 Removed_illtyped=0 Skipped_nonbool_pairs=0
;; =============================================================

;; Declarations/definitions (original + any auto-added Bool stems)
(declare-const patient_age_value_recorded_now_in_years Real)
(declare-const patient_body_mass_index_value_recorded_now_withunit_kg_per_m2 Real)
(declare-const patient_has_diagnosis_of_hypertensive_disorder_now Bool)
(declare-const patient_has_diagnosis_of_hypertensive_disorder_now@@controlled_on_consistent_medication_for_6_months Bool)
(declare-const patient_is_taking_anticoagulant_now@@chronic_consistent_dose Bool)
(declare-const patient_is_taking_anticoagulant_now Bool)
(declare-const patient_has_diagnosis_of_type_2_diabetes_mellitus_now Bool)
(declare-const patient_has_diagnosis_of_type_2_diabetes_mellitus_now@@diet_controlled Bool)
(declare-const patient_has_diagnosis_of_hypercholesterolemia_now Bool)
(declare-const patient_has_diagnosis_of_hypercholesterolemia_now@@statin_controlled Bool)

;; AUTO auxiliary (qualifier => stem) links [Bool→Bool]
(assert (! (=> patient_has_diagnosis_of_hypercholesterolemia_now@@statin_controlled patient_has_diagnosis_of_hypercholesterolemia_now) :named AUTO_AUXILIARY_QUAL_IMPLIES_STEM_0))
(assert (! (=> patient_has_diagnosis_of_hypertensive_disorder_now@@controlled_on_consistent_medication_for_6_months patient_has_diagnosis_of_hypertensive_disorder_now) :named AUTO_AUXILIARY_QUAL_IMPLIES_STEM_1))
(assert (! (=> patient_has_diagnosis_of_type_2_diabetes_mellitus_now@@diet_controlled patient_has_diagnosis_of_type_2_diabetes_mellitus_now) :named AUTO_AUXILIARY_QUAL_IMPLIES_STEM_2))
(assert (! (=> patient_is_taking_anticoagulant_now@@chronic_consistent_dose patient_is_taking_anticoagulant_now) :named AUTO_AUXILIARY_QUAL_IMPLIES_STEM_3))

;; Other kept assertions
(assert (! (and (>= patient_age_value_recorded_now_in_years 40.0) (<= patient_age_value_recorded_now_in_years 80.0)) :named REQ1_COMPONENT0_OTHER_REQUIREMENTS))
(assert (! (and (>= patient_body_mass_index_value_recorded_now_withunit_kg_per_m2 25.0) (<= patient_body_mass_index_value_recorded_now_withunit_kg_per_m2 40.0)) :named REQ2_COMPONENT0_PRESCREEN_NOTES_MUST_COMPLETELY_SUFFICE))
(assert (! (=> patient_has_diagnosis_of_hypertensive_disorder_now patient_has_diagnosis_of_hypertensive_disorder_now@@controlled_on_consistent_medication_for_6_months) :named REQ6_COMPONENT0_OTHER_REQUIREMENTS))
(assert (! (=> patient_is_taking_anticoagulant_now patient_is_taking_anticoagulant_now@@chronic_consistent_dose) :named REQ6_COMPONENT1_OTHER_REQUIREMENTS))
(assert (! (=> patient_has_diagnosis_of_type_2_diabetes_mellitus_now patient_has_diagnosis_of_type_2_diabetes_mellitus_now@@diet_controlled) :named REQ6_COMPONENT2_OTHER_REQUIREMENTS))
(assert (! (=> patient_has_diagnosis_of_hypercholesterolemia_now patient_has_diagnosis_of_hypercholesterolemia_now@@statin_controlled) :named REQ6_COMPONENT3_OTHER_REQUIREMENTS))
