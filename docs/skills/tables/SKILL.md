---
name: tables
description: Use when building, reformatting, or cleaning up a regression or descriptive table for publication — journal star cutoffs (JM / MS / AER / QJE / JCR), booktabs templates, variable labels, row/column layering, significant figures, alignment, and decluttering. Sibling to visualization; never re-runs the model, never invents Notes content, never changes a number.
allowed-tools: Read, Edit
invocation: auto
---
Format a regression or descriptive table — the figure's sibling artifact — for publication. The discipline is narrower than for figures: tables have one job (display numbers exactly), so the rules are about **formatting and presentation**, never re-running the model.

For figures, see [../visualization/SKILL.md](../visualization/SKILL.md). For the validity audit that should run before any table is drafted, see [report](../report/SKILL.md) → Pre-report Validity Check.

For the design rationale behind the "Design principles" checklist below — outcome labels, comparison-driven orientation, width allocation, the two-digit rule, alignment, and decluttering — see [references/design-principles.md](references/design-principles.md). It collects the standard sources (Schwabish, Gelman, Ehrenberg, Keith Head, booktabs).

---

## When to Use

- Converting raw `lm()` / `feols()` / `reg` / `stargazer` / `modelsummary` / `pandas.describe()` output into a publication-ready table
- Switching a paper's tables between journals during revision (e.g. *AER* → *JM*)
- Cleaning up a draft table's labels, precision, ordering, or layout for readability
- Producing a final booktabs LaTeX block for the typesetter

Do **not** use this when the underlying numbers are still moving — format last, after the analysis is frozen.

---

## Non-negotiable rules

1. **Never change a number.** Coefficients, SEs, p-values, N, R² — round only to whatever the source provided unless the user explicitly asks for fewer decimals.
2. **Never re-run the regression.** The table is the input; this skill formats it. If the source lacks a quantity (e.g. adjusted R²), flag it; do not compute it.
3. **Never invent the "Notes" line.** Notes content must come from the source or from explicit user input.
4. **Stars must match the journal's convention exactly** (table below).

---

## Design principles — the short list

A table is read, not glanced at: it exists to let the reader find an exact number and compare it to its neighbor. Every rule below serves one of those two jobs. Full rationale and sources in [references/design-principles.md](references/design-principles.md).

- **Label, don't symbolize.** Self-explanatory word labels (`Ad spending`, not `ADSPND` or `β₁`); put the model symbol in parentheses *below* the label when notation must be preserved.
- **Put outcomes above regression columns.** Give each model or outcome–specification pair its own column by default. Name the dependent variable in the header, using a shared heading when several columns use the same outcome. Use the leftmost column for regressors, contrasts, and summary labels. Name each outcome in its panel heading when stacking panels.
- **Name the outcome clearly.** Use a heading that identifies what is measured, such as `ChatGPT sessions`. Retain units and distinctions needed to interpret the values. Put fuller measurement definitions in the notes when supported by the source.
- **Choose orientation by comparison.** Outcome rows can suit descriptive tables and summaries that report the same statistics or treatment contrast for each outcome. Group columns by subgroup when each group reports the same statistics. Use stacked panels when columns would become too narrow. Preserve meaningful sequences across specifications or time periods.
- **Wrap text at phrase breaks.** Reserve space for complete estimates, SEs, and intervals, including signs, brackets, and markers. Shorten labels or wrap them within their cells. If width is still tight, adjust padding, reconsider the orientation, or use stacked panels. See [cell wrapping](references/design-principles.md#cell-wrapping).
- **Give the reader a denominator.** Report a baseline — mean of the DV (overall or by group), or the control-group level — usually as a foot block, so a coefficient can be *sized*, not just signed: `0.056` against a `0.077` mean is a ~70% shift.
- **Two effective digits.** Choose units so coefficients carry 2–3 meaningful digits (avoid `0.000032` and `75432.8`); keep the decimal count *constant within a column*.
- **Align for scanning.** Right-align (or decimal-align) numbers, left-align text, header alignment matches its column. Sentence case — never Title Case or ALL CAPS.
- **Vertically center peer column headings.** When single-line and multiline headings share a header row, center them vertically within that row while preserving their horizontal alignment. Keep higher-level group headings in a separate row.
- **Declutter.** booktabs rules only (`\toprule` / `\midrule` / `\bottomrule`), thin and light; **no vertical rules, ever**; group rows with indented stubs and trimmed `\cmidrule(lr)`, not lines; white space over shading.
- **Keep uncertainty with its estimate.** In model columns, place parenthesized SEs directly below their coefficients by default. Keep any reported CI adjacent to its estimate and follow the journal's layout when specified. Put observation counts, specification indicators, and fit statistics in labeled rows below the estimates.
- **Numbering.** In a report or manuscript, default to **Table 1, Table 2** in order of first mention, independent of figure numbering. Follow the document's template and venue requirements. A standalone table can use a short title alone.
- **Type.** Use the document's body font for table headers, entries, and notes. In a 12 pt report, set these in 10 pt by default (`\footnotesize` in standard 12 pt LaTeX `article`). Follow the document's template and venue requirements.
- **Caption and notes.** Put the short descriptive caption above the table at body-text size, with only the label and number in bold (**Table 1:**). In LaTeX, let `\caption` assign the number, place `\label` after it, and refer to the table with `\ref`. Put any needed notes in one single-spaced paragraph below it. See [The Notes block](#the-notes-block).

---

## Journal-specific conventions

| Journal                            | Booktabs               | Star cutoffs                     | Notes                                                              |
| ---------------------------------- | ---------------------- | -------------------------------- | ------------------------------------------------------------------ |
| *Journal of Marketing*           | Yes, three-line header | `* p<.10, ** p<.05, *** p<.01` | Coefficients above SEs (in parentheses); 1 decimal for percentages |
| *Marketing Science*              | Yes                    | Same as JM                       | R² **and** adjusted R² always reported                      |
| *American Economic Review*       | Yes                    | `* p<.10, ** p<.05, *** p<.01` | SEs below coefficients                                             |
| *Quarterly Journal of Economics* | Yes                    | Same as AER                      | Extra panel separator                                              |

---

## Estimation observations and specification rows

Use the row label **`Observations`**, meaning estimation observations, with a count for each specification, except for standalone GMM reporting below. Do not label it `N` or append `(unit-periods)`. Define the observation unit in the notes when needed, for example, "Observations are firm-months."

For panel DiD, distinguish only these two cases:

- **Canonical panel DiD:** use the number of unit-period records actually used by the fitted regression, after its exclusions.
- **Staggered DiD:** for CSDiD, Chen–Sant'Anna–Xie efficient DiD, `fect`, or another estimator, verify what its sample-size field counts. Report distinct observed unit-period records in the package-retained estimation sample after preprocessing and exclusions. Count reused records once across comparisons or stages. An untreated-only fitting count, a unique-unit count, and the full estimation-observation count are different quantities; do not silently substitute one for another. Routine CSDiD reporting does not require reconstructing the exact union of records contributing to a particular aggregate ATT.

Estimation observations need not equal the number of units multiplied by the number of weeks, including in staggered DiD. That equality holds only when the counted sample is the complete retained unit-by-week panel; staggered adoption alone does not imply inequality.

Obtain counts from the R estimator's verified accessor or saved sample metadata, following the [DiD package guidance](../did/guidance/r-packages-and-sample-counts.md). For panel `did::att_gt()` results, the analysis should supply `nrow(res$DIDparams$data)` as `Observations` and `res$n` as the optional unit count. The current `did` package's `nobs()` returns units, whereas `fixest` returns estimation rows. Do not automatically relabel either as the other's quantity. Any retained-sample audit belongs to the analysis workflow and must use package-produced records or inclusion indicators after the estimator's exclusions; do not reconstruct eligibility from the raw data. Do not sum counts across reused comparisons. An overall count does not imply every event-time effect uses every record. Under this formatting skill, flag a missing or ambiguous count rather than rerunning estimation or constructing a new count.

**Standalone GMM tables:** when reporting GMM results alone, including Chen–Sant'Anna–Xie efficient DiD, use **`Units`** as the sample-size row and omit `Observations` by default. This is the user's reporting convention. Report distinct retained estimation units from verified package metadata. For `gmm::gmm()`, `NROW(fit$gt)` supplies that count only when there is exactly one moment-matrix row per retained unit; otherwise obtain the unique-unit count from the saved estimation sample. Moment rows, clusters, and moment conditions are not automatically units. In a table comparing GMM with other estimators, keep `Units` and `Observations` distinct; never put a unit count in an `Observations` row or force an unavailable panel count.

Report actual fixed-effect dimensions with labels such as `Firm FE` and `Calendar-month FE`, rather than numbers of firms or periods. Include these rows only when they describe the estimator used; do not impose a TWFE specification on staggered DiD. Separate unit and period counts are optional when they materially clarify sample support. Fixed-effect labels do not replace the observation definition or count.

Put clustering level and any supplied cluster count in the notes by default, not separate table rows. Identify column-specific differences in the notes; use rows only when those differences are clearer to compare there.

## The Notes block

Add a notes block when readers need details beyond the caption, labels, and table body. Set it directly below the table as **one single-spaced paragraph**, beginning once with italic *Notes:* followed by regular text. Use the table width or the text width, whichever makes the note easier to read. Let the lines wrap naturally. State shared details once and identify any differences by column or panel within the paragraph. For a note tied to a specific entry, use the same lowercase superscript letter on the entry and its explanation.

In LaTeX, use one `\item` inside `tablenotes` for a table-width note. For a text-width note, put the paragraph in a `\linewidth` minipage after `threeparttable` inside the same float. In HTML, use one `<p>`. End the paragraph with the following information when applicable:

- **Final content — the significance legend.** `*** p<0.01, ** p<0.05, * p<0.1` (per the journal's cutoffs above). Keep it inline at the end of the paragraph when the table uses significance stars.
- **Immediately before the legend — the parenthetical key.** What the parentheses hold and the dispersion details: *what's in parentheses* (SE, t-stat, or CI), the *SE type* (robust / clustered / bootstrap, with reps), the *clustering level*, and the *number of clusters*. E.g. *"Robust standard errors clustered at the firm level (142 clusters) in parentheses."* It precedes the legend so readers learn what the parentheses contain before interpreting the stars. If there are no stars, this key ends the paragraph; omit it when there are no parenthetical statistics to explain.

Place the remaining content earlier in the same paragraph, in the order below. These categories organize sentences; they are not separate displayed paragraphs or headings. Use this menu to select what readers need to interpret the display; it is not a checklist to reproduce in every note. Avoid repeating information already clear in the caption, labels, or table body:

1. **Scope** — what the table reports and over what: estimator/method (OLS, 2SLS, logit, marginal effects), sample and population, time period, unit of observation, the meaning of `Observations` and relevant exclusions, and the dependent variable if it isn't in the caption. Do not repeat the observation count already shown in the table.
2. **Specification** — fixed-effect and control sets included, weighting (sample weights, IPW), coefficient scale/transform (logs, standardized, percentage points), winsorizing/trimming, and the baseline or DV mean that *sizes* the coefficients.
3. **Definitions** — expand abbreviations and constructed measures; say what any reference line, cutoff, or shaded region means (ask the user; never guess — non-negotiable rule 3).
4. **Provenance & cross-refs** — `Source: …`; "See Table 3 / column (2)"; data vintage or replication pointer.

So "add a note that the sample drops 2020" slots into **Scope/Specification near the beginning**. "We now cluster at the state level" **replaces the existing parenthetical key** before the legend. A new abbreviation joins the **Definitions** sentences. When editing an existing notes block, insert content by type and retain a single paragraph, with the applicable inference key and legend at the end.

**Figures use the same notes format.** Put the numbered caption above the figure and the notes paragraph below it in the LaTeX float. Add any details needed to read the figure, including what error bars or bands represent, the inference method or number of clusters, binning or smoothing, meanings of unlabelled marks, and any units or sample information missing from the axes and caption. See [visualization](../visualization/references/annotations.md#exhibit-titles-and-latex-panels).

### Concise notes without defensive prose

Apply paper-writing's [scope guidance](../paper-writing/references/main-text.md#state-the-answer-directly) and [evidence-preserving voice](../paper-writing/references/academic-voice.md#preserve-the-evidence): add a qualification when omitting it would change the reader's interpretation, confidence in the result, or use of it. State the supported information directly. A note should make the display understandable on its own; fuller methodological justification and general limitations belong in methods or discussion.

Keep necessary definitions, sample restrictions, reference categories, and inference details. Remove stacked hedges, generic disclaimers, repeated limitations, and procedural narration that add no understanding. Prefer precise labels such as "Unadjusted association" when accurate over appending a general warning about causality. Retain a local caveat when this particular display would otherwise mislead; brevity is not a reason to conceal a material limitation.

Keep source checks and unresolved author questions outside the publication note. Resolve a missing detail from the available material or raise it with the author; do not fill the gap with speculative or defensive prose. For example, when supported, "Standard errors clustered at the firm level are in parentheses" needs no added account of how the wording was verified or why influence scores were not described.

### Inference wording for tables and figures

State the inference method and clustering level in reader-facing language, using the source output, code, or explicit user input as evidence. Apply the concise-note rule above when deciding how much detail to include.

- **Name clustering explicitly.** For firm-clustered SEs, write "Standard errors clustered at the firm level are in parentheses." A corresponding figure note can read "Error bars show 95% pointwise confidence intervals; standard errors are clustered by firm." Match the actual method, coverage, and cluster identifier; add the cluster count when supplied.
- **Separate observation and inference units.** Firm-month observations can have standard errors clustered by firm. State each where relevant; do not infer clustering from the row unit, fixed effects, treatment-assignment unit, or the name of a score array. Preserve all dimensions of multiway clustering.
- **Keep influence-score mechanics in methods unless needed to interpret the display.** "Firm influence scores" or "firm-cluster influence scores" does not replace the clustering statement. When the construction matters, describe the actual aggregation, such as "influence scores aggregated at the firm-cluster level." Preserve bootstrap method, resampling level, and pointwise versus simultaneous coverage when applicable; score-based procedures do not all imply conventional clustered SEs.
- **Resolve ambiguity during preparation.** "Firm influence scores" alone does not establish the inference method. Check the available source or raise the missing detail with the author outside the note. Do not invent clustering or other inference settings.

## Workflow

```
Identify journal + input → Parse → Apply rules → Validate → Emit
```

### Step 1 — Identify the target journal and input format

One question: target journal and input file (or pasted text). If both already provided, skip.

Source formats commonly seen:

- LaTeX from `stargazer` / `modelsummary` / `texreg`
- HTML from R Markdown / Quarto
- CSV / TSV from a spreadsheet export
- Plain-text regression output (parse line by line)

### Step 2 — Parse

Extract: variable names, coefficients, standard errors (or t-stats), estimation-observation counts and their definitions, R², F-stat, dependent variable label. Verify the meaning of a source field named `N` before labeling it `Observations`.

Keep each estimate attached to its source outcome, specification, sample, uncertainty, and applicable note. Use row/column identifiers in the working representation so reordering and relabeling preserve these associations.

### Step 3 — Apply the rules

Two layers, in order:

**Journal rules (mechanical):** header rows (`\toprule`, column titles, `\midrule`); coefficient rows with SE in parentheses (or below, per journal); significance stars per the journal's convention; summary rows (`\midrule`, then `Observations`, or `Units` for standalone GMM, R² when applicable); `\bottomrule`; notes line (`\multicolumn{...}{l}{\textit{Notes:} ...}`).

**Design pass (presentation):** use model columns for standard regression tables and identify the dependent variables in the headers. Use outcome rows for a summary of comparable statistics, or stack panels to fit the page. Relabel cryptic variable names and ask when a name is ambiguous. Put fuller measurement definitions in the notes. Set a consistent decimal count per column, allocate width for complete estimates and intervals, and place controls in a separate panel when they crowd the headline rows. Preserve the underlying values (see Non-negotiable rule 1).

### Step 4 — Validate

- Every coefficient in the source appears in the output (no silent drops)
- Every estimate remains paired with the correct outcome, specification, sample, uncertainty, and note after reordering or relabeling; an unchanged collection of numbers is insufficient
- Every star matches its p-value per the journal's convention
- Column count is consistent across all rows (no `&` mismatches)
- Sample counts preserved exactly, with `Observations` verified to mean estimation observations, or `Units` verified to count retained units for standalone GMM; necessary sample definitions and applicable clustering appear in notes, and FE rows describe the actual specification
- Decimal count consistent within each column; no value silently re-rounded beyond the requested display precision
- Regression column or panel headers identify the substantive outcomes and necessary units. If outcomes occupy the leftmost column, verify that each row summarizes a comparable set of results by outcome. Keep measurement qualifications grounded in the source.
- In the rendered table, peer column headings with different line counts are vertically centered within their shared row, preserve their horizontal alignment, and sit below any separate higher-level group-heading row
- At the intended display size, the chosen orientation supports the main comparison, estimates and intervals fit intact, and type remains readable
- Wrapped text stays within its cell. On a continued page, column headings repeat and each estimate stays with its uncertainty.
- In the assembled document, the numbered caption is above the table and any notes are below it, subject to the document's required style. Cross-references resolve to the correct table.
- Inference notes match the source method and clustering dimensions; observation units and influence-score mechanics do not substitute for an explicit clustering statement
- Notes retain information needed to interpret the display and omit redundant qualifications, generic disclaimers, and internal verification commentary
- When present, notes render as one paragraph with one "Notes:" label, no forced line breaks or separate items, and the applicable parenthetical key followed by the significance legend inline at the end

If a check fails, repair the formatting from the source and repeat the affected checks. If the source cannot resolve the discrepancy, report it outside the publication note and leave the output unverified. Do not emit a table as final until the checks pass; a more attractive layout cannot compensate for an incorrect association.

### Step 5 — Emit (compile-ready snippet)

```latex
% Example for 12 pt article. Requires booktabs, threeparttable, caption, and setspace.
% Keep only applicable note content.
\begin{table}[ht]
\centering
\captionsetup{position=top,font=normalsize,labelfont=bf,textfont=normalfont}
\begin{threeparttable}
\caption{<from user>}
\label{tab:<from user>}
{\footnotesize
\begin{tabular}{lrr}
\toprule
Dependent variable & <Outcome 1> & <Outcome 2> \\
 & (1) & (2) \\
\midrule
<Regressor or contrast> & <estimate> & <estimate> \\
 & (<SE>) & (<SE>) \\
\midrule
Observations & ... & ... \\
$R^2$    & ... & ... \\
\bottomrule
\end{tabular}
}
\begin{tablenotes}[flushleft]
\setstretch{1}\footnotesize
\item \textit{Notes:} <scope, specification, definitions, source — in reading order, from source/user>. Standard errors clustered at the <level> are in parentheses. ${}^{*}\,p<0.1$, ${}^{**}\,p<0.05$, ${}^{***}\,p<0.01$.
\end{tablenotes}
\end{threeparttable}
\end{table}
```

---

## Notes for extending

- **Multi-panel tables.** Add a `panels` parameter that takes multiple input files and stacks them with panel labels (Panel A, Panel B). The header-detection logic in Step 2 already handles most of the work.
- **Output formats beyond LaTeX.** Markdown and HTML are mostly mechanical: same parse stage in Step 2, different emitter in Step 5. The design principles transfer unchanged; only the rule/alignment syntax differs.

---

## Report

Output uses the Quick Template — three labeled lines, **Definition** / **Description** / **Takeaway**. (For multi-section writeups, see [report](../report/SKILL.md).)

**Definition (measure):** Tables produced (count, target journal, output paths); whether all coefficients survived validation; whether the notes line came from source or user; which design-pass changes were made (relabels, re-ordering, decimal harmonization).
**Analyses:** Journal-specific rules applied (star cutoffs, SE placement, R² reporting); design rules applied; deviations from the source format that required user confirmation.
**Takeaway:** Whether the table is submission-ready or has flagged validation failures (silent coefficient drop, missing R², star/p-value mismatch) requiring human sign-off.
