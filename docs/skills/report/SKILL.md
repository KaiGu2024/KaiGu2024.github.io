---
name: report
description: Use when writing up the result of an analysis, modeling run, or data exploration into a structured deliverable — triggers on "summarize the findings", "write this up", "give me the executive summary", "draft the writeup", "report what we found", as well as explicit "report" requests. Quick Template (Definition / Description / Takeaway) for single-step outputs. Writing Pipeline for short, consolidated reports centered on findings and the data and definitions needed to interpret them. Optional modules cover empirical-code validity audits and industry benchmarks.
allowed-tools: Read, Edit, Write
---

## Quick Template

```
**Definition (measure):** The primary output and how it is quantified.
**Description:** What the figure or table shows — observable pattern, numbers, direction.
**Takeaway:** What we conclude — practical significance, flag concerns.
```

Use the Quick Template for single-step skill outputs (a scraping run, an annotation batch, an EDA). A standalone display can use a short title alone. Use the Writing Pipeline below for multi-section analysis reports.

Keep the core pipeline applicable across report types. Load specialized checks only when relevant:

- For an empirical report backed by analysis code, use the optional [empirical validity audit](references/empirical-validity.md) before drafting §3 Findings.
- For an industry benchmark, consult the optional [benchmark sources](references/benchmark-sources.md).

## Writing Style

Give each sentence one main message and each paragraph one governing point. Use transitions to show how the next analysis advances the report's question. See the [academic voice guide](https://github.com/KaiGu2024/KaiGu2024.github.io/blob/main/docs/skills/paper-writing/references/academic-voice.md) for prose revision.

State what the analysis establishes in direct, affirmative language. Develop each finding in one place with its evidence and interpretation. Explain scope, assumptions, and uncertainty where they first affect the finding's meaning, credibility, or use. Repeat a qualification only when readers need it to interpret a later claim. See [State the answer directly](https://github.com/KaiGu2024/KaiGu2024.github.io/blob/main/docs/skills/paper-writing/references/main-text.md#state-the-answer-directly).

Open each substantive section and subsection with its purpose and why it matters to the report's question or decision. A short purpose clause or the preceding transition can do this work. See the [section-opening guidance](https://github.com/KaiGu2024/KaiGu2024.github.io/blob/main/docs/skills/paper-writing/references/main-text.md#motivate-section-and-subsection-openings).

Aim for section and subsection titles under five words. Use familiar labels for navigation and brief, parallel phrases for substantive topics. Give a heading more words when precision requires them. See the [heading guidance](https://github.com/KaiGu2024/KaiGu2024.github.io/blob/main/docs/skills/paper-writing/references/main-text.md#section-and-subsection-titles).

---

## Writing Pipeline

### Title

`Report — {Name}`

Start the report body directly after the title. Give the purpose in a sentence when readers need orientation, then use the sections below as needed.

### §1 Data & Sample

Present the sample as a sequence:

1. **Full universe:** State the substantive population and inclusion rule directly. Do not use an internal label such as “U2 frame” or “risk set” without immediately explaining who or what it includes.
2. **Observation rule:** State the data source, collection period, pull date, unit of observation, denominator, matching rule, important filters, and N-funnel (N at each filtering step). When applicable, show a simple sequence: full universe → source or match intersection → substantive threshold → primary sample. Define each filter once, apply stage counts sequentially, and explain major attrition. Translate material filters from code into substantive inclusion rules: state who or what remains, the exact threshold when meaningful, and why the restriction matters. Do not narrate conditions that are only computational safeguards or are logically implied by prior filters; keep them in code if needed. Verify that identifiers are unique at the intended unit and that joins or crosswalks have the intended mapping; report exceptions that affect interpretation.
3. **Observed subsets:** Move from the full universe to each observed subset and final sample. State which analyses use each subset and why.

**Analysis-layer map:** When a report has multiple analytical layers with different samples or units, add one compact table after the sample sequence:

| Analysis layer | Actual unit and sample | Relevant count | Time window, if needed |
|---|---|---:|---|
| [Subquestion or analysis] | [Unit and inclusion rule] | [Count appropriate to that unit] | [Period] |

Use the table to show which evidence supports each analysis, not to inventory all available data coverage. Retain units with zero observed records when they belong to the analysis population. Label layers that are not language- or repository-level by their actual unit, and report the count appropriate to that unit rather than forcing an inapplicable language or repository count.

**Observed zeros:** Define what a zero means under the collection rule. Distinguish *“no matched record was found”* from the stronger claim that the platform offers no support.

**Data objects and measures:** Introduce unfamiliar data sources, acronyms, and technical labels at first mention; say what each source directly measures, spell out acronyms, and link to the primary source when useful. Name conceptually different objects separately rather than grouping them under a broad label. For example, a Hugging Face dataset listing is a tagged repository, whereas OPUS parallel text is an external count of aligned translated text; they are not interchangeable measures of “training data.” Define nonstandard terms in plain language at first use (for example, *dedicated translation model*, *OPUS parallel text*, *repository-language edge*, or *listed dataset*), with the full metric definition in §2.

**Takeaway:** State the sample's coverage, selection concerns, and whether it can support a claim of representativeness. Keep collection limitations only when they materially change what a zero, count, or estimate means; put qualifying operational details in a data footnote.

Keep this section descriptive. Put regression functional forms, controls, and estimation choices in the relevant analysis section immediately before the result they qualify.

**Suite note:** if this report is one of several sharing the same sample and definitions (e.g., a fact-sheet suite), replace §1/§2 with a one-line pointer — *"Sample and definitions: see [Suite Reference]"* — and omit the full restatement.

### §2 Definitions

Define only nonstandard concepts and measures needed to interpret the findings. Group them by analytical role and present them in the order used later.

- **Numerical measure:** State its construction or formula, unit and denominator, time reference, and the meaning of zero or missing values.
- **Classification:** State its inclusion rule, relevant threshold, whether classes are mutually exclusive, and important exclusions.
- **Proxy:** State what it is intended to approximate, how it is constructed, and the likely direction of measurement error.
- **External data object:** Distinguish what it directly measures from the economic concept it may proxy.

Use compact prose. Formula, unit, and range are required only when meaningful. Cite the canonical source for a standard metric only when needed, and define it here only if the report's operationalization differs.

Do not place sample counts, empirical findings, regression specifications, or inventories of unavailable variables in Definitions. Put them in Data and Sample, the relevant Analysis section, or Limitations, respectively.

### §3 Findings

Order findings so each one prepares readers for the next. Add a subsection for a distinct substantive question. Use short descriptive headings that name the outcome, group, relationship, or process, such as *Regional Coverage* or *Usage by Age*. Develop the answer in the prose.

1. **Question and purpose.** Establish what the analysis will resolve and why that matters. Carry forward any question and rationale already supplied by the preceding transition.
2. **Empirical setup.** Give the comparison and method details readers need to interpret the evidence. Explain changes in sample, unit, or specification that affect the answer. Refer to shared methods when they already supply the context.
3. **Evidence and meaning.** State the finding, give a meaningful magnitude and comparison, and explain what follows. Use a table or figure when it helps readers see the evidence and point to the relevant values or patterns. Report null and mixed findings with enough information about precision to interpret them. Match the strength of the claim to the design.

These steps can share a paragraph or span several. Put heterogeneity, benchmarks, sensitivity checks, and limitations beside the finding they explain or qualify. Give them a separate section when they answer a distinct question or need sustained treatment. Point readers to §2 or the suite's shared definitions when they need a measure's definition. Flag deviations from the planned analysis as exploratory. See the [Results guide](https://github.com/KaiGu2024/KaiGu2024.github.io/blob/main/docs/skills/paper-writing/references/sections/results.md) for developing connected findings.

#### Exhibit discipline

- Identify the main findings before selecting displays. Use a figure for a pattern, a table for precise comparisons, or a sentence for a simple contrast. One display can support several connected claims. Use short descriptive titles that name the quantity and comparison, calibrated to the evidence. See [exhibit titles](https://github.com/KaiGu2024/KaiGu2024.github.io/blob/main/docs/skills/paper-writing/references/sections/results.md#exhibit-titles-and-panel-subtitles).
- Put the numbered caption above each table or figure. Throughout the report, number tables and figures in separate sequences by first mention in the text, using **Table 1, Table 2** and **Figure 1, Figure 2**. Refer to each display by its number. In LaTeX, put `\label` after `\caption` and use `\ref` for the number. Follow any existing template or course, venue, or user requirements.
- Disclose units in three complementary layers: use the axis label or table heading for the metric and aggregation; the LaTeX caption or panel subtitle for the population or analytical object; and the note for what one observation represents, the universe, denominator, sample size or missing-data coverage, and exclusions. For example: axis **Median parameters per foundation model**; panel subtitle **Foundations adopted for low-market languages**; note **Unit: one registry-recognized foundation model; 25 of 27 adopted foundations have measured parameter counts.** Do not repeat the same text across all three layers.
- For comparable panels, generate each panel independently and combine them under one figure number only when they jointly establish one argument and use compatible units, populations, denominators, and scales. Otherwise use separate figure floats.
- For combined figures, default to **1 × 2** for two panels, **1 × 3** for three, and **2 × 2** for four (rows × columns). If three panels need more width, use two panels across the first row and one below. Stack two panels when they need the extra width to remain readable. Follow visualization's [panel layout guidance](../visualization/SKILL.md#panel-layout) for sizing and alignment.
- Before accepting an exhibit, verify that the code's aggregation level, axis or column heading, LaTeX caption or panel subtitle, prose, and note all describe the same unit. Never alternate casually among units such as languages, repositories, models, and foundation models.
- Audit the meaning of every visual mark: distinguish observed from fitted values, levels from differences, and uncertainty from descriptive spread in the legend, note, or caption. Check that lines, points, shading, intervals, and labels match those meanings.
- After compiling the report, check caption and note placement, display numbering, and cross-references. Inspect each figure in the compiled document for readable, unclipped labels.
- When dropping an analysis, remove its prose, definitions used only by that analysis, code that generates it, generated output files, and cross-references—not merely its LaTeX input.

#### Figure and table notes

When readers need details beyond the title and labels, put one concise, single-spaced paragraph directly below the display, beginning with italic *Notes:* followed by regular text. Use the display width or the text width, whichever makes the note easier to read. State shared details once and identify differences by panel letter or column number within the paragraph. Include the display-specific details readers need to interpret it. Keep shared methods, identification logic, assumptions, and substantive argument in the main text.

Use the applicable items in this order:

1. **Scope.** Identify the population, time period, observation unit, and any material sample size, coverage, or exclusions.
2. **Specification.** State the estimand, comparison, and relevant controls, fixed effects, or weights.
3. **Definitions.** Explain measures, transformations, units, denominators, reference categories, and how to read panels or markings.
4. **Source.** Identify the data or external source when needed. Point to a section or appendix for further detail when helpful.
5. **Inference.** Explain the SEs or intervals and any clustering. End with the significance legend when the display uses stars.

Use lowercase superscript letters for notes tied to specific table entries. Follow the target journal's convention for significance markers.

```text
Notes: [Population, period, observation unit, and material coverage.] [Specification.] [Measures and display conventions.] Source: [data or citation]. [Uncertainty and clustering.] [Significance legend.]
```

### §N Heterogeneity *(if applicable)*

Explain why the subgroup comparison matters and report what it establishes. Support claims about differences across groups with evidence on the contrast itself. Relate the pattern to a proposed mechanism when the evidence bears on it.

### §N Benchmark (if applicable)

**Analysis:** comparison table against prior work on the same measure — 1 highly relevant source is enough; add more only if they materially differ in sample or method. For industry comparisons, consult the optional [benchmark sources](references/benchmark-sources.md).

| Source         | Measure | Value | Time period | Sample |
| -------------- | ------- | ----- | ----------- | ------ |
| *This study* | …      | …    | …          | …     |
| [Prior work]   | …      | …    | …          | …     |

Flag **data differences** (time period, sample size, selection mechanism, geography, platform) and **measure differences** (numerator/denominator, aggregation level, behavioral vs. self-reported) for each comparator.

Explain what the comparison establishes and how differences in data or measurement affect its interpretation. Identify explanations for divergence when the evidence supports them.

### §N Limitations *(if applicable)*

Explain which limitations matter for the conclusion, how they could change it, and what evidence would help resolve them. State where the finding applies when scope affects its use.

---

## Manuscript Handoff

Use the report's findings and source locators as inputs when invoking paper-writing to draft manuscript sections. Follow its [section guides](https://github.com/KaiGu2024/KaiGu2024.github.io/blob/main/docs/skills/paper-writing/SKILL.md) for structure and journal requirements.

Use the [claim-to-source check](https://github.com/KaiGu2024/KaiGu2024.github.io/blob/main/docs/skills/paper-writing/references/review-checks.md#claim-to-source-check) when drafting from raw outputs, resolving discrepancies, or auditing evidence. Keep verified citations and mark essential gaps in working drafts or raise them outside clean prose.

---

## LaTeX Format

Default to **12 pt Times New Roman with double-spaced body text** for new LaTeX reports. Follow the document's existing template or any course, venue, or user formatting requirements when supplied.

Use this preamble with XeLaTeX.

```latex
\documentclass[12pt]{article}
\usepackage{fontspec}
\setmainfont{Times New Roman}
\usepackage{setspace}
\usepackage{caption}
\doublespacing
```

### Display type

Set captions in **12 pt Times New Roman** and bold only the label and number. In the default setup, use `\captionsetup{position=top,font=normalsize,labelfont=bf,textfont=normalfont}` inside the float. Set table headers, table entries, and any table or figure notes in **10 pt Times New Roman** with local `\footnotesize`. For a single-spaced figure note, use `{\setstretch{1}\footnotesize\raggedright\textit{Notes:} ...\par}` below the graphic. See the [LaTeX table example](../tables/SKILL.md#step-5--emit-compile-ready-snippet).

### Display spacing

Place each table or figure with its caption and notes as one display, preferably between paragraphs near its first mention. Use the template's float spacing for a consistent visible gap from the surrounding prose. In LaTeX, `\intextsep` controls the gap above and below an in-text float, `\textfloatsep` the gap between prose and a page-top or page-bottom float, and `\floatsep` the gap between stacked floats at a page edge. Keep these at the template settings unless the compiled layout or a formatting requirement calls for an adjustment. Set any shared adjustments in the preamble. [LaTeX float spacing](https://latexref.xyz/Floats.html#intextsep)

Check adjacent prose, captions, and notes in the compiled PDF. The caption and notes should read as part of the display, with a clear gap between the complete display and the prose. Adjust float placement if the page has a large blank gap.

## TeX Build and Cleanup

- After every edit to a `.tex` file, immediately compile the affected document before making further writing edits or reporting completion.
- Use the document's documented build command. For the preamble above, run `xelatex -interaction=nonstopmode -halt-on-error <file>.tex` twice from the report directory. For an existing pdfLaTeX context report, run `pdflatex` twice with the same options.
- If a TeX compiler is unavailable or the build fails, report the source/PDF mismatch explicitly and do not present the PDF as current.
- After a successful build, remove only that document's generated intermediates: `.aux`, `.bbl`, `.bcf`, `.blg`, `.fdb_latexmk`, `.fls`, `.lof`, `.log`, `.lot`, `.out`, `.run.xml`, `.synctex.gz`, and `.toc`. Keep the `.tex` source and final `.pdf`. Retain the affected `.log` only while diagnosing a failed build.

---

## Conventions

Write brief and to the point — remove word, sentence, or section that adds length without adding new information.

- **One job** — make each paragraph advance one coherent claim and each table or figure supply one distinct piece of evidence. Split unrelated claims; remove duplicated exhibits and process narration.
- **Current design** — describe the implemented design and findings directly. Mention superseded versions only when the comparison is substantively useful.
- **Technical terms** — do not remove a term solely because it is specialized. Keep it when it names a necessary empirical construct, but define it in the same sentence in ordinary language. Remove internal shorthand with no common use when it adds no precision. After one reading, a reader outside the field should be able to state what is counted, who is included, and why the distinction matters.
- **Scale consistency** — flag when effect sizes across analyses are on different scales (pp vs. log-odds vs. standardized).
- **Data provenance** — record when data was pulled and which script cleaned it; *"recent data"* is not recoverable.
- **Concrete over vague** — "N = 14,203; 47 duplicates removed" beats "the dataset was cleaned."
- **Uncertainty** — pair inferential estimates with the relevant interval or standard error in the prose or accompanying exhibit. Discuss precision when it changes the substantive answer.
- **Practical significance** — report effect sizes; state whether the result clears a meaningful threshold.
- **Confirmatory vs. exploratory** — label post-hoc findings explicitly; the same data cannot generate and test a hypothesis.
- **Flag threats** — name the main concern.
- **Explicit grammar** — attach modifiers to the object they describe. When several clauses concern the same outcome, name that outcome as the grammatical subject.
- **Report format** — use connected prose to develop findings and their interpretation. Use lists for findings readers need to reference separately, short summaries, or audit items. Use arrows to show documented sequences, such as sample construction.
