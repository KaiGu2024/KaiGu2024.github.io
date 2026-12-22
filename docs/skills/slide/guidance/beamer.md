# Preparing the Beamer files

Use the shared [Beamer template](../assets/slide.tex). Copy it to `slide.tex` in the deck's working directory. Use a separate directory for each deck to keep the filenames stable. Retain the source and required assets for revisions. Keep preparation notes and build intermediates outside the delivery folder.

## Layout

- Use the template's white 16∶9 canvas, navy text, muted labels and blue accent. Keep projection-size type. Shorten text or split a dense comparison across frames to preserve readability.
- Start with a plain centered title frame. Center the whole block near the middle of the slide. Set the main title and optional subtitle in bold Palatino on separate unbroken lines. Center authors, affiliations and date below. Use verified metadata. Adjust a long title line locally and check the rendered width. Allow more space before the authors than between title lines.
- The optional `\keymessage` field places one short sentence below the date. Leave it empty for a formal talk.
- Declare each block with `\section{...}`. The small section label sits above the substantive frame title. Use explicit finding numbers so they match the overview regardless of how many earlier sections appear. For example, `\section{Finding 2 · Persistence}` followed by `\begin{frame}{The initial gain fades by week eight}`. After `\appendix`, declare `\section{Backup}`.
- Use explicit frames, one page per frame. Put exactly one substantive `\note{...}` inside every frame. Separate speaking units with a blank line or `\par` and use `\textbf{...}` for selective emphasis. Each presenter page shows the current slide on the left and its numbered note on the right.
- Save required assets under `assets/` relative to `slide.tex`. Prefer vector PDF for figures and PNG or JPEG for raster images. Cite external facts and reproduced material concisely with `\source{...}` when useful.

## Build

Run the requested jobs from the directory containing `slide.tex`. Run each selected command twice after source or note changes. The presenter job compiles directly from the source and works independently.

**Presenter job**

```bash
pdflatex -interaction=nonstopmode -halt-on-error -jobname=slide_presenter "\def\shownotes{1}\input{slide.tex}"
```

**Projection job**

```bash
pdflatex -interaction=nonstopmode -halt-on-error slide.tex
```

## Inspect the deliverables

1. Check the final logs for missing assets or characters, undefined references, overfull boxes and errors. Fix the source and repeat the requested builds. Identify any blocked build and which output is current.
2. Count explicit frames and notes. Match each frame to one presenter page, including title and backup. Check that the right side contains the matching slide number and text. Where both jobs run, verify equal page counts and compare every projection page to its presenter counterpart in order.
3. Render the title, question, overview, densest evidence, distinct finding layouts, conclusion and longest note. Inspect the title alignment, section labels, chart keys, table text, source lines, note spacing and bold emphasis. Reflow clipped material. Inspect literature and backup pages when present.
4. Save disposable previews under `exploratory/previews/slides/<slug>/` in the project root and keep them out of version control. Preserve the editable TeX and referenced assets. Deliver only the requested PDFs.
