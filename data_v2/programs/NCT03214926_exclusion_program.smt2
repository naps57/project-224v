;; ===================== QUALIFIER LINKER =====================
;; Rule: add (qualifier => stem) only when BOTH are Bool; remove (stem => qualifier); drop ill-typed implications.
;; Added_aux=0 Removed_reverse=0 Removed_illtyped=0 Skipped_nonbool_pairs=0
;; =============================================================

;; Declarations/definitions (original + any auto-added Bool stems)
(declare-const patient_mds_updrs_part_iii_score_value_recorded_now Real)
(declare-const patient_montreal_cognitive_assessment_score_value_recorded_now Real)
(declare-const patient_is_unable_to_wear_or_operate_google_glass_now Bool)

;; Other kept assertions
(assert (! (not (> patient_mds_updrs_part_iii_score_value_recorded_now 57.0)) :named REQ0_COMPONENT0_OTHER_REQUIREMENTS))
(assert (! (not (< patient_montreal_cognitive_assessment_score_value_recorded_now 21.0)) :named REQ1_COMPONENT0_OTHER_REQUIREMENTS))
(assert (! (not patient_is_unable_to_wear_or_operate_google_glass_now) :named REQ2_COMPONENT0_OTHER_REQUIREMENTS))
