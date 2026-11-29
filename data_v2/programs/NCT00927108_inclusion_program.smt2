;; ===================== QUALIFIER LINKER =====================
;; Rule: add (qualifier => stem) only when BOTH are Bool; remove (stem => qualifier); drop ill-typed implications.
;; Added_aux=4 Removed_reverse=0 Removed_illtyped=0 Skipped_nonbool_pairs=0
;; =============================================================

;; Declarations/definitions (original + any auto-added Bool stems)
(declare-const patient_has_undergone_craniotomy_now@@elective Bool)
(declare-const patient_has_undergone_ventriculostomy_now@@elective Bool)
(declare-const patient_has_undergone_biopsy_of_muscle_or_nerve_now@@elective Bool)
(declare-const patient_has_undergone_craniectomy_now@@emergency_for_life_threatening_condition Bool)
(declare-const patient_has_undergone_biopsy_of_muscle_or_nerve_now Bool)
(declare-const patient_has_undergone_craniectomy_now Bool)
(declare-const patient_has_undergone_craniotomy_now Bool)
(declare-const patient_has_undergone_ventriculostomy_now Bool)

;; AUTO auxiliary (qualifier => stem) links [Bool→Bool]
(assert (! (=> patient_has_undergone_biopsy_of_muscle_or_nerve_now@@elective patient_has_undergone_biopsy_of_muscle_or_nerve_now) :named AUTO_AUXILIARY_QUAL_IMPLIES_STEM_0))
(assert (! (=> patient_has_undergone_craniectomy_now@@emergency_for_life_threatening_condition patient_has_undergone_craniectomy_now) :named AUTO_AUXILIARY_QUAL_IMPLIES_STEM_1))
(assert (! (=> patient_has_undergone_craniotomy_now@@elective patient_has_undergone_craniotomy_now) :named AUTO_AUXILIARY_QUAL_IMPLIES_STEM_2))
(assert (! (=> patient_has_undergone_ventriculostomy_now@@elective patient_has_undergone_ventriculostomy_now) :named AUTO_AUXILIARY_QUAL_IMPLIES_STEM_3))

;; Other kept assertions
(assert (! (or patient_has_undergone_craniotomy_now@@elective patient_has_undergone_ventriculostomy_now@@elective patient_has_undergone_biopsy_of_muscle_or_nerve_now@@elective patient_has_undergone_craniectomy_now@@emergency_for_life_threatening_condition) :named REQ0_COMPONENT0_PRESCREEN_NOTES_MUST_COMPLETELY_SUFFICE))
(assert (! true :named REQ1_COMPONENT0_OTHER_REQUIREMENTS))
(assert (! true :named REQ2_COMPONENT0_OTHER_REQUIREMENTS))
(assert (! true :named REQ3_COMPONENT0_OTHER_REQUIREMENTS))
