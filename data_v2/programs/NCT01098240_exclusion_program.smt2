;; ===================== QUALIFIER LINKER =====================
;; Rule: add (qualifier => stem) only when BOTH are Bool; remove (stem => qualifier); drop ill-typed implications.
;; Added_aux=1 Removed_reverse=0 Removed_illtyped=0 Skipped_nonbool_pairs=0
;; =============================================================

;; Declarations/definitions (original + any auto-added Bool stems)
(declare-const patient_has_diagnosis_of_mental_disorder_now@@other_than_major_depressive_disorder Bool)
(declare-const patient_is_using_tobacco_product_now Bool)
(declare-const patient_has_finding_of_alcohol_abuse_or_dependence_now Bool)
(declare-const patient_has_finding_of_substance_abuse_or_dependence_now Bool)
(declare-const patient_is_taking_monoamine_oxidase_inhibitor_inthepast10weeks Bool)
(declare-const patient_is_pregnant_now Bool)
(declare-const patient_is_breastfeeding_now Bool)
(declare-const patient_has_finding_of_clinically_significant_abnormality_on_tests_or_examination_now Bool)
(declare-const patient_has_diagnosis_of_mental_disorder_now Bool)

;; AUTO auxiliary (qualifier => stem) links [Bool→Bool]
(assert (! (=> patient_has_diagnosis_of_mental_disorder_now@@other_than_major_depressive_disorder patient_has_diagnosis_of_mental_disorder_now) :named AUTO_AUXILIARY_QUAL_IMPLIES_STEM_0))

;; Other kept assertions
(assert (! (not patient_has_diagnosis_of_mental_disorder_now@@other_than_major_depressive_disorder) :named REQ0_COMPONENT0_OTHER_REQUIREMENTS))
(assert (! (not patient_is_using_tobacco_product_now) :named REQ1_COMPONENT0_OTHER_REQUIREMENTS))
(assert (! (not (or patient_has_finding_of_alcohol_abuse_or_dependence_now patient_has_finding_of_substance_abuse_or_dependence_now)) :named REQ2_COMPONENT0_OTHER_REQUIREMENTS))
(assert (! (not patient_is_taking_monoamine_oxidase_inhibitor_inthepast10weeks) :named REQ3_COMPONENT0_OTHER_REQUIREMENTS))
(assert (! (not (or patient_is_pregnant_now patient_is_breastfeeding_now)) :named REQ4_COMPONENT0_OTHER_REQUIREMENTS))
(assert (! (not patient_has_finding_of_clinically_significant_abnormality_on_tests_or_examination_now) :named REQ5_COMPONENT0_OTHER_REQUIREMENTS))
