# From sources to slides

## Find the evidence

Use the manuscript, project outputs or analysis supplied for the task. For a paper, prefer TeX and resolve included files, the bibliography, tables and figure paths. With a PDF alone, extract the full paper with MinerU (`magic-pdf -p <paper.pdf> -o paper/<slug> -m auto`). Read the extracted text and use the content list and images for exhibit details. Check difficult passages, equations and crops against the original pages. Retrieve the paper first when given a stable identifier. Ask for the missing source if the work cannot be identified.

For an analysis in progress, work directly from the current design memo, code, tables and figures. Identify decisions still open. Record each claim's source in the working notes, including the file, page or panel, transformations and applicable sample. Flag unresolved gaps and keep unsupported estimates out of the deck.

For external motivation, trace a statistic to the original survey question, data series or study. Check who was measured, what they did, the denominator and the time window. For a trend, check that the measure and population are comparable across dates. Name any difference between the external population and the study sample that affects interpretation. A downstream cost can establish the stakes while its cause remains open.

Give concise visible credit and record publisher, year, source location, URL and retrieval date in the working notes. Verify comparisons to prior literature in the manuscript and cited sources, consulting the originals for precise claims about novelty or differences. Derive research findings and exhibits from the paper or verified project outputs.

## Make the comparison legible

- Preserve values, signs, units, denominators, samples, benchmarks and uncertainty. Give a reported interval or standard error alongside each inferential estimate. Interpret an imprecise result by stating the range of effects the data support.
- Define measures at first use. Explain what zero represents and distinguish coverage gaps from observed absences. Show the sample counts that affect interpretation.
- For causal claims, explain the source of variation, comparison group, key assumption and relevant diagnostic. Name a material threat and explain its consequence. For descriptive comparisons, state the pattern and scope directly. Identify exploratory analyses.
- For a model, explain the intuition, distinctive prediction and link to evidence. Keep equations that clarify the argument and define unfamiliar symbols immediately below them.
- Use the paper's figures or verified outputs. Check crops for reference groups, axes, units, legends and intervals. Preserve meaningful group colors. Rebuild tables in native LaTeX with `booktabs`. Keep enough rows and columns to evaluate the claim.
- Use one dominant comparison per frame. A sentence may carry a simple contrast. Use a table for exact values and a figure for a pattern. State whether marks represent observations, fitted values, changes or uncertainty.
- Give the source or a material qualification on the frame where it matters. Keep detailed provenance and secondary specifications in preparation notes or backup.

Before delivery, trace each visible claim and each claim in the notes to the source. Compare the title, figure labels, note, sample and underlying calculation. Check that the design supports the language and that the conclusion preserves the scope of the comparison.
