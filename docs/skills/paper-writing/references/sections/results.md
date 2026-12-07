# Results

Develop the empirical answer through connected findings. Help readers understand what was found, how much it matters, and how the evidence answers the question.

## Build a sequence of answers

Read the title, abstract, conceptual framework, and methods to identify the questions the paper promises to answer. Order findings by their logical dependencies: what must readers understand before the next result becomes meaningful? A sequence may trace a process across actors and outcomes, establish a benchmark before evaluating alternatives, or develop a puzzle before examining its explanation. Choose the progression that serves this paper; neither script order nor table numbering determines it.

Give central answers priority while retaining evidence that materially qualifies them. A descriptive pattern can establish the phenomenon before estimation; several component results may be needed before an aggregate answer makes sense. Use a brief opening roadmap when the sequence needs orientation. Subsection headings and transitions may suffice in a shorter section.

Select evidence by its [role in the argument](abstract.md#select-evidence-by-its-job). Place mechanisms, heterogeneity, robustness, and prior-estimate comparisons where they explain or change the answer. Flag a promised answer that the analysis leaves unresolved.

## Open with the question and its stakes

Begin the Results section and each substantive subsection by establishing the question being answered and why it matters, before describing an empirical technique or giving the finding. A useful progression is **local question and stakes → approach or comparison → decisive evidence → interpretation**. These are argumentative functions, not four mandatory sentences or paragraphs. A familiar approach may need only a brief reference to Methods.

Use what readers already know to motivate what they need to learn next. For a main effect, connect the outcome to the paper's central uncertainty. For heterogeneity, explain why the contrast changes the theory, scope, or decision. For a mechanism, identify the unresolved explanation and what the proposed comparison can distinguish. For robustness, name the threat and why it could change the conclusion before introducing the alternative specification. A roadmap listing analyses does not by itself supply these reasons.

For example, an illustrative mechanism opening could read: "The productivity gains leave open whether workers acquire skills that persist without assistance. This distinction matters for the durability of the gains. We therefore examine performance during interruptions to assistance." This is original teaching prose, not a quotation or a claim about the user's study. Use it only as an illustration of the sequence; the actual rationale and design must come from the supplied evidence.

Keep the motivation local and economical. A short purpose clause can lead directly into the result when the comparison is already understood. Carry forward a question and rationale supplied by the preceding transition rather than repeating them. See the [shared opening rule](../main-text.md#motivate-section-and-subsection-openings) and [verified source examples](../evidence/section-opening-examples.md).

## Develop findings and interpretation together

A passage ordinarily needs a substantive point, enough orientation to understand the comparison, decisive evidence with a table or figure locator, and an explanation of what follows. These functions can span several paragraphs. After establishing the local question and its stakes, introduce unfamiliar comparisons or local methods before interpreting them; otherwise move directly to the finding and avoid restarting the methods section. Later paragraphs developing the same answer can lead with their substantive point without repeating the opening motivation.

Report magnitudes in meaningful units with an intelligible comparison base. Explain the few estimates that carry the argument. Tables and figures can carry uncertainty estimates; discuss precision in prose when it changes the substantive answer.

Explain how results relate: complementary outcomes can strengthen an interpretation, reveal an offsetting response, or show that an aggregate masks differences. State the connection; a sequence of effects on different outcomes alone does not identify the causal links between them. Use transitions to carry forward what has been learned and the question that remains.

Close a developed finding with a synthesis when it brings the evidence together. Broader literature contributions and stakeholder implications can develop in [Discussion](discussion.md); interpretation needed to understand a result belongs here.

## Make magnitudes and comparisons interpretable

Use benchmarks that answer the substantive question: a baseline outcome, a meaningful threshold, another group's response, a prior estimate, or a competing method. Explain what each comparison evaluates. Improving on a weaker benchmark can coexist with substantial error against the relevant target. Comparing an estimate only with zero may leave the central theoretical or practical question unanswered.

Keep scales clear: levels versus changes, percentages versus percentage points, totals versus per-unit quantities, and means versus medians or tails. Give a relative measure an absolute counterpart when a small denominator obscures magnitude. Explain sample changes or differences from prior studies that affect the comparison, using a comparison table if several distinctions need to be read together.

When adding components into an aggregate, explain coverage, weights, and time horizon, using compatible units and nonoverlapping components. An identity among levels need not hold among estimates from different samples or transformed models; a median of differences need not equal a difference of medians. Keep detailed construction in [Data and Methods](data-and-methods.md) or the appendix and explain what the aggregate represents beside its estimate.

Introduce a simulation, counterfactual, or back-of-the-envelope calculation through its question, benchmark, and main inputs. Explain the assumptions or scenario choices driving its answer. For structural work, connect observed moments, estimated parameters, model fit, and counterfactual outcomes as the argument requires.

## Explain variation and evaluate interpretations

Use heterogeneity to answer where, for whom, or under what conditions the result changes. Motivate the contrast through theory, institutions, the question, or an exploratory pattern. Describe planned and exploratory work accurately.

For a claim that effects differ, report evidence about their difference; significance in one group and insignificance in another does not establish heterogeneity. Explain interactions or combined coefficients in terms of the substantive contrast. Distinguish within-group changes from composition changes, especially when group membership or sample selection can respond to treatment. Describe variation in estimates separately from uncertainty about each estimate.

Develop a mechanism argument through the proposed process and the evidence that helps explain it. Identify the link the analysis examines and whether it distinguishes the account from plausible alternatives. Patterns and proxies can support an explanation without identifying every causal step.

For an alternative-explanation check, connect the concern to its empirical implication, the analysis, and how its result affects the interpretation. A paper can also establish an important answer while leaving its mechanism open.

## Integrate uncertainty and sensitivity

Distinguish a precisely small estimate from an imprecise one by relating intervals or tests to substantively meaningful effects. Nonrejection alone establishes neither no effect nor equivalence. Give an informative null pattern its place in the argument.

Organize sensitivity evidence around the conclusion and the concern it addresses. Explain changes in magnitude or precision under alternative measures, samples, specifications, or assumptions, noting when the target itself changes. Keep results that change the answer in the main text and defer repetitive supporting estimates to the appendix. Use a separate robustness section when several connected concerns need sustained treatment.

When drawing a conclusion across many outcomes or subgroups, describe the overall pattern and any multiplicity adjustment used.

## Give displays and prose complementary jobs

Choose a figure for a pattern, a table for precise comparisons, or a compact numerical statement for a simple contrast. One display can support several connected claims. Refine an existing display before adding another and explain unfamiliar encodings.

Use captions and notes for units, samples, benchmarks, transformations, and uncertainty conventions. Use prose for the implication. Explain constructed values and distinguish confidence intervals from dispersion or scenario ranges. Make uncertainty legible and keep repeated magnitudes consistent in value and rounding.

### Numbering and notes

Put the numbered caption above each table or figure by default. Set it at body-text size and bold only the label and number. Use **Table 1, Table 2** and **Figure 1, Figure 2** as separate sequences, each in order of first mention in the manuscript. Refer to each display by number. Follow the manuscript template and venue requirements. In LaTeX, place `\label` after `\caption` and use `\ref` for the number.

When readers need details beyond the title and labels, put one concise, single-spaced paragraph directly below the display, beginning with italic *Notes:* followed by regular text. Use the display width or the text width, whichever makes the note easier to read. State shared details once and identify differences by panel or column within the paragraph. Use lowercase superscript letters for notes tied to specific table entries. Follow the [notes guidance](../../../tables/SKILL.md#the-notes-block) for note order and inference wording.

### Exhibit titles and panel subtitles

Prefer short descriptive exhibit titles that name the outcome or analytical object and the comparison dimension. For coefficient and heterogeneity exhibits, `Effects on [outcome] by [dimension]` is a useful default, such as `Effects on employment by baseline age`. `Heterogeneity` is optional; a title need not announce a finding. Use effect language only when supported by the design; for descriptive or associational displays, name the quantity or relationship instead. Avoid bare `Change`, `Results`, or `Heterogeneity` without the substantive object.

Titles must not imply established subgroup differences without supporting contrast or interaction tests. `Larger employment effects for younger workers` makes a stronger claim than `Effects on employment by baseline age`; significance in one group and insignificance in another does not justify the stronger title. Distinguish group-specific effects from differences between effects in the title and note. Apply the same evidentiary standard to panel subtitles and any requested takeaway title.

For a combined figure, let the overall title state the common subject and parallel panel subtitles name the changing outcome, population, or specification. For example, `Effects on employment by baseline characteristics` with panels `Age` and `Education`. Use a shared note for common definitions and panel-specific clauses for differences; ensure the title, axes, note, and prose describe the same estimand. Keep event-study y axes outcome-only under the visualization convention; the surrounding title and note supply the effect interpretation.

When panels warrant one combined figure, default to **1 × 2** for two panels, **1 × 3** for three, and **2 × 2** for four (rows × columns). If three panels need more width, use two panels across the first row and one below. Stack two panels when they need the extra width to remain readable. Follow visualization's [panel layout guidance](../../../visualization/SKILL.md#panel-layout) for grouping, sizing, and alignment, and its [exhibit-title and TeX-panel guidance](../../../visualization/references/annotations.md#exhibit-titles-and-latex-panels) for other figure types, numbering, and caption placement. See the [focused exemplar audit](../evidence/figure-title-examples.md) for observed practices and the limits of generalizing them.

Use [tables](../../../tables/SKILL.md) or [visualization](../../../visualization/SKILL.md) for display execution. Source record: [three-paper results audit](../../audits/results-three-paper-audit.md).
