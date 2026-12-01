# Trial record

Keep one CSV/JSON row per specification, linked to a readable batch note. Use fields relevant to the design and mark the rest inapplicable.

| Field | Content |
|---|---|
| Identity/status | Stable specification ID, comparison-design family and measurement variant, date, code/input/config hashes, versions; proposed/estimated/failed/retired/superseded/unavailable and reason |
| Motivation | Diagnosed problem, rationale, prior results inspected, exploratory/confirmatory status |
| Estimand | Population, scale/units, treatment/encouragement, horizon/aggregation, assumptions |
| Sample | Panel/repeated cross-section/aggregate frame, observation and assignment units, eligibility/dates, N by group/period, exclusions, attrition/composition, overlap |
| Estimation sample size | Verified count for the table's `Observations` row, or `Units` for standalone GMM; package/version, accessor or saved sample indicator, what it counts, exclusions, and whether it covers the full estimator or a particular stage/horizon; keep unit and observation counts distinct |
| Group measurement | Operational definitions of treated/comparison membership, sources/endpoints, thresholds and baseline windows; membership/timing changes relative to the benchmark |
| Outcome measurement | Construct/source, coverage/coding changes, aggregation/denominator, zero/missing rules, transformation/cap and cutoff source |
| Transformation/tail rule (if applicable) | Center/SD definition and baseline dates; pooled versus unit-specific SD, zero/small-SD handling; unit-day/week/month resolution; winsorization versus observation trimming versus whole-unit exclusion; cutoff population/weights/zeros, operation order, affected mass and sample shares; common-sample benchmark |
| Timing | Calendar resolution and boundaries, treatment/instrument clock, anticipation/reference, reversals/carryover, concurrent interventions |
| Windows | Screening, training, tuning, validation, estimation, summary, display; reuse for selection |
| Comparison design | Conceptual comparison group and rationale, resulting treatment contrast, eligibility by cohort/time, donor attrition, fixed/changing cohort support |
| Adjustment | Representation versus balance weights, features/dates, tuning, estimated components |
| Diagnostics | Group paths, influence, balance, ESS, maximum weights, support, lead RMS/joint test/equivalence |
| Outcome result | Estimate/SE/CI/level, units, covariance path, stated benchmark |
| Efficiency (if applicable) | Source of wide CI; same-target versus changed-target comparison; added assumptions/information; preperiod/comparison moments; covariance conditioning/regularization; nuisance folds/tuning; benchmark and candidate SE/CI with interval type; clusters/ESS; bias/coverage evidence and selection history |
| Heterogeneity (if applicable) | Modifier and baseline definition, hypothesis/cutoff timing, subgroup targets/support/shares, estimates and direct contrasts with joint covariance, aggregation reconciliation, subgroup/contrast trend evidence, sensitivity and search family |
| IV result (only if applicable) | Instruments, first stage, reduced form, matched contrast, strength, ratio, confidence-set type/bounds |
| Inference | Procedure and target, pointwise or simultaneous coverage and family, source of reference variation, serial and cross-unit dependence, treated/control cluster counts and usable periods. Record applicable settings (degrees of freedom, block length, resamples, donor count and attainable coverage), survey design, nuisance tuning, and multiplicity. |
| Validation | Convergence/tolerance, independent checks, unsupported points and failures |
| Presentation | Main/supporting reason, full/display paths, outcome-informed selection/cropping |
| Conclusion | What changed, remaining threat, evidence needed next |

Keep unit-level membership/influence private. Preserve failed trials under their original IDs and record reasons for unavailable estimates separately from estimated zeros.

Reader-facing columns: `specification | population/scale change | N and ESS | lead discrepancy | post effect [CI] | interpretation`. For an IV design, add first-stage, strength, and IV confidence-set columns.
