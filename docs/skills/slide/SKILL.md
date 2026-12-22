---
name: slide
title: Slide Generation
permalink: /skills/slide/
description: Prepare a full academic presentation for a conference, job talk, seminar, reading group, class or discussion of another paper. Build a Beamer deck with a literature review, connected findings, speaker notes and matching projection and presenter PDFs.
---

# Academic presentations

Use the occasion and audience to set the depth. Work in a dedicated deck directory, by default `slide/<slug>/`. For a live talk, allow enough slides to explain the research, position its contribution and walk through the evidence. Use the same structure and deliverables for the presenter's own research and for a paper by others.

## Prepare the argument

Read `guidance/research-storyline.md` and `guidance/evidence.md`. Write `notes/<slug>.md` with the central question, motivating evidence, answer, question-by-question comparisons, source locations, planned figures, speaking time and backup material. Read `guidance/talk-delivery.md` before drafting notes.

For the author's own work, use “we” where natural. For another paper, credit the authors, attribute their claims and distinguish the presenter's assessment. A reading group may close with a discussion question grounded in the evidence.

## Build the talk in this order

| Block | What the audience should learn |
|---|---|
| Title | Center the title, optional subtitle and author details. Greet the audience, introduce the presenter and credit the authors in the note. |
| Motivation | Show what changed, who faces a consequential choice or which observation poses a puzzle. Use external evidence where it sharpens the question. |
| Research Question | Pose the central question on a dedicated slide. |
| Overview | Follow the question immediately with the numbered subquestions and a preview of the answers. |
| Literature and Contribution | Explain what prior work establishes and what this paper changes. |
| Setting | Show how the institution, market or model works. Introduce the conceptual framework here when it supplies predictions. |
| Data | Establish sample construction, coverage, measurement and the unit of comparison. |
| Research Design and Findings | With one design, explain it once before the findings. With several, present Design 1 → Finding 1 → Design 2 → Finding 2 and continue in overview order. |
| Conclusion | Answer the central question, integrate the findings and give the implication. |
| Backup | Prepare supporting evidence for specific audience questions. |

## Open the talk

Follow the [motivation examples](guidance/research-storyline.md#motivate-the-specific-question). Give a revealing comparison room to stand alone. Add a second frame when it changes how the audience reads the first, for example by showing a consequence of the trend or a competing explanation. End on the uncertainty the study can resolve. Return to the opening decision in the conclusion and explain what the findings imply for it.

## Develop the contribution

Give the literature review enough space to explain each relevant debate. For each stream, state one established result with verified author–year citations, explain what remains unresolved and show how the present study changes the answer. Where two papers disagree, explain the difference in setting, measurement or design that matters. End with the specific contribution and why this setting can reveal it. Use as many slides as the argument and speaking time warrant.

## Design for a live audience

Plan each finding as a sequence of claims. Allow room for the main estimate, mechanism, heterogeneity, diagnostic or scope condition that changes its meaning. Use the section label for **Finding 1**, **Finding 2** and so on. Give each frame a substantive title. Close the sequence by explaining why the next question follows.

Choose the layout for the task. A timeline can clarify variation, aligned columns can compare two designs, and a full-width figure can reveal a pattern. Give the audience time to read unfamiliar evidence. Keep the decisive comparison on screen and move supporting details to backup. For new figures and substantial redesigns, follow the [shared figure review](https://github.com/KaiGu2024/KaiGu2024.github.io/blob/main/docs/skills/visualization/guidance/figure-review.md) in the sibling `visualization` skill. Place verified existing figures directly.

## Compile and review

Use `assets/slide.tex` and `guidance/beamer.md`. Build **slide.pdf** for projection and **slide_presenter.pdf** with numbered speaker notes from the same `slide.tex`. Write one spoken note for every frame, including the title and backup. Run both builds after changes.

Check the argument against the overview, verify the literature claims and evidence, inspect both PDFs and read the notes in sequence. Report the two PDF paths, slide count, checks completed and any unresolved evidence or timing questions.
