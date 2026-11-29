;; ===================== QUALIFIER LINKER =====================
;; Rule: add (qualifier => stem) only when BOTH are Bool; remove (stem => qualifier); drop ill-typed implications.
;; Added_aux=4 Removed_reverse=0 Removed_illtyped=0 Skipped_nonbool_pairs=0
;; =============================================================

;; Declarations/definitions (original + any auto-added Bool stems)
(declare-const patient_has_surgical_evacuation_of_hematoma_planned_inthefuture24hours Bool)
(declare-const patient_is_taking_antithrombotic_agent_inthehistory Bool)
(declare-const patient_is_taking_non_steroidal_anti_inflammatory_agent_inthehistory Bool)
(declare-const patient_is_pregnant_now Bool)
(declare-const patient_has_finding_of_condition_making_participation_difficult_per_physician_now Bool)
(declare-const patient_has_diagnosis_of_intracerebral_hemorrhage_now@@due_to_trauma Bool)
(declare-const patient_has_diagnosis_of_intracerebral_hemorrhage_now@@due_to_aneurysm_rupture Bool)
(declare-const patient_has_diagnosis_of_intracerebral_hemorrhage_now@@due_to_other_secondary_cause Bool)
(declare-const patient_has_diagnosis_of_intracerebral_hemorrhage_now@@secondary Bool)
(declare-const patient_has_diagnosis_of_intracerebral_hemorrhage_now Bool)

;; Existing auxiliary assertions
(assert (! (=> (or patient_has_diagnosis_of_intracerebral_hemorrhage_now@@due_to_trauma patient_has_diagnosis_of_intracerebral_hemorrhage_now@@due_to_aneurysm_rupture patient_has_diagnosis_of_intracerebral_hemorrhage_now@@due_to_other_secondary_cause) patient_has_diagnosis_of_intracerebral_hemorrhage_now@@secondary) :named REQ1_AUXILIARY0))

;; AUTO auxiliary (qualifier => stem) links [Bool→Bool]
(assert (! (=> patient_has_diagnosis_of_intracerebral_hemorrhage_now@@due_to_aneurysm_rupture patient_has_diagnosis_of_intracerebral_hemorrhage_now) :named AUTO_AUXILIARY_QUAL_IMPLIES_STEM_0))
(assert (! (=> patient_has_diagnosis_of_intracerebral_hemorrhage_now@@due_to_other_secondary_cause patient_has_diagnosis_of_intracerebral_hemorrhage_now) :named AUTO_AUXILIARY_QUAL_IMPLIES_STEM_1))
(assert (! (=> patient_has_diagnosis_of_intracerebral_hemorrhage_now@@due_to_trauma patient_has_diagnosis_of_intracerebral_hemorrhage_now) :named AUTO_AUXILIARY_QUAL_IMPLIES_STEM_2))
(assert (! (=> patient_has_diagnosis_of_intracerebral_hemorrhage_now@@secondary patient_has_diagnosis_of_intracerebral_hemorrhage_now) :named AUTO_AUXILIARY_QUAL_IMPLIES_STEM_3))

;; Other kept assertions
(assert (! (not patient_has_surgical_evacuation_of_hematoma_planned_inthefuture24hours) :named REQ0_COMPONENT0_OTHER_REQUIREMENTS))
(assert (! (not patient_has_diagnosis_of_intracerebral_hemorrhage_now@@secondary) :named REQ1_COMPONENT0_OTHER_REQUIREMENTS))
(assert (! (not (or patient_is_taking_antithrombotic_agent_inthehistory patient_is_taking_non_steroidal_anti_inflammatory_agent_inthehistory)) :named REQ2_COMPONENT0_OTHER_REQUIREMENTS))
(assert (! (not patient_is_pregnant_now) :named REQ3_COMPONENT0_OTHER_REQUIREMENTS))
(assert (! (not patient_has_finding_of_condition_making_participation_difficult_per_physician_now) :named REQ4_COMPONENT0_CAN_ALWAYS_GO_FROM_SATISFIED_TO_NOTSATISFIED))
