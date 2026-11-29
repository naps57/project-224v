;; ===================== QUALIFIER LINKER =====================
;; Rule: add (qualifier => stem) only when BOTH are Bool; remove (stem => qualifier); drop ill-typed implications.
;; Added_aux=3 Removed_reverse=0 Removed_illtyped=0 Skipped_nonbool_pairs=0
;; =============================================================

;; Declarations/definitions (original + any auto-added Bool stems)
(declare-const patient_has_diagnosis_of_undifferentiated_non_hodgkin_lymphoma_now Bool)
(declare-const patient_has_diagnosis_of_undifferentiated_non_hodgkin_lymphoma_now@@newly_diagnosed Bool)
(declare-const patient_has_diagnosis_of_diffuse_large_cell_lymphoma_now Bool)
(declare-const patient_has_diagnosis_of_diffuse_large_cell_lymphoma_now@@newly_diagnosed_with_central_nervous_system_involvement Bool)
(declare-const patient_has_diagnosis_of_non_hodgkin_lymphoma_now Bool)
(declare-const patient_has_diagnosis_of_non_hodgkin_lymphoma_now@@recurrent Bool)
(declare-const patient_has_diagnosis_of_acute_lymphoblastic_leukemia_french_american_british_l3_now Bool)
(declare-const patient_has_diagnosis_of_b_cell_leukemia_now Bool)
(declare-const patient_has_finding_of_lactate_dehydrogenase_at_least_500_old_method_or_2000_new_method_now Bool)
(declare-const patient_bone_marrow_lymphoblast_value_recorded_now_withunit_percent Real)
(declare-const patient_has_finding_of_lymphoblasts_on_cerebrospinal_fluid_cytospin_now Bool)
(declare-const patient_has_finding_of_intracranial_mass_on_computed_tomography_or_magnetic_resonance_imaging_now Bool)
(declare-const patient_has_finding_of_central_nervous_system_involvement_by_lymphoma_now Bool)
(declare-const patient_has_undergone_therapy_for_disease_other_than_non_hodgkin_lymphoma_inthehistory Bool)

;; Existing auxiliary assertions
(assert (! (= patient_has_finding_of_central_nervous_system_involvement_by_lymphoma_now (or patient_has_finding_of_lymphoblasts_on_cerebrospinal_fluid_cytospin_now patient_has_finding_of_intracranial_mass_on_computed_tomography_or_magnetic_resonance_imaging_now)) :named REQ0_AUXILIARY0))
(assert (! (=> patient_has_diagnosis_of_undifferentiated_non_hodgkin_lymphoma_now patient_has_diagnosis_of_non_hodgkin_lymphoma_now) :named REQ0_AUXILIARY1))
(assert (! (=> patient_has_diagnosis_of_diffuse_large_cell_lymphoma_now patient_has_diagnosis_of_non_hodgkin_lymphoma_now) :named REQ0_AUXILIARY2))

;; AUTO auxiliary (qualifier => stem) links [Bool→Bool]
(assert (! (=> patient_has_diagnosis_of_diffuse_large_cell_lymphoma_now@@newly_diagnosed_with_central_nervous_system_involvement patient_has_diagnosis_of_diffuse_large_cell_lymphoma_now) :named AUTO_AUXILIARY_QUAL_IMPLIES_STEM_0))
(assert (! (=> patient_has_diagnosis_of_non_hodgkin_lymphoma_now@@recurrent patient_has_diagnosis_of_non_hodgkin_lymphoma_now) :named AUTO_AUXILIARY_QUAL_IMPLIES_STEM_1))
(assert (! (=> patient_has_diagnosis_of_undifferentiated_non_hodgkin_lymphoma_now@@newly_diagnosed patient_has_diagnosis_of_undifferentiated_non_hodgkin_lymphoma_now) :named AUTO_AUXILIARY_QUAL_IMPLIES_STEM_2))

;; Other kept assertions
(assert (! (or patient_has_diagnosis_of_undifferentiated_non_hodgkin_lymphoma_now@@newly_diagnosed patient_has_diagnosis_of_diffuse_large_cell_lymphoma_now@@newly_diagnosed_with_central_nervous_system_involvement patient_has_diagnosis_of_non_hodgkin_lymphoma_now@@recurrent patient_has_diagnosis_of_acute_lymphoblastic_leukemia_french_american_british_l3_now patient_has_diagnosis_of_b_cell_leukemia_now) :named REQ0_COMPONENT0_PRESCREEN_NOTES_MUST_COMPLETELY_SUFFICE))
(assert (! (or patient_has_finding_of_lactate_dehydrogenase_at_least_500_old_method_or_2000_new_method_now (> patient_bone_marrow_lymphoblast_value_recorded_now_withunit_percent 5.0) patient_has_finding_of_central_nervous_system_involvement_by_lymphoma_now) :named REQ0_COMPONENT1_OTHER_REQUIREMENTS))
(assert (! true :named REQ1_COMPONENT0_OTHER_REQUIREMENTS))
(assert (! (not patient_has_undergone_therapy_for_disease_other_than_non_hodgkin_lymphoma_inthehistory) :named REQ2_COMPONENT0_OTHER_REQUIREMENTS))
