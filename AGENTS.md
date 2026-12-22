# Personal Academic Website — AGENTS.md

## Project Overview

Personal academic website for Kai Gu (PhD student in Marketing, Bocconi University), hosted on GitHub Pages at `kaigu2024.github.io`. The repo has three concerns, in order of weight:

1. **The website itself** — `docs/` is the Jekyll publishing root. Bio, papers, CV, reading group, skill library, learning materials.
2. **Agent skills** — Only the skills listed on the Resources page are public. Keep other skills on the local machine and Google Drive.
3. **Reading-group decks** — new presentations use the Beamer workflow in the `slide` skill. Preserve existing published decks in their original format.

This is NOT a research replication package; the research-specific Data Provenance / Citation Policy / AI Disclosure sections are intentionally omitted.

---

## Directory Layout

```
website/
├── AGENTS.md           # this file
├── code/cv.tex         # LaTeX CV source
├── output/             # LaTeX build artifacts (do not edit manually)
├── docs/               # GitHub Pages root
│   ├── index.html      # personal site landing
│   ├── css/
│   │   ├── tokens.css  # source-of-truth design tokens for the SITE brand
│   │   └── style.css   # site styles
│   ├── assets/
│   │   ├── cv.pdf      # copied from output/cv.pdf after recompile
│   │   └── photo.jpg
│   ├── skills/         # skill library (see "Skill library" below)
│   └── reading_group/  # Reading-group index and published session files
├── notes/              # working notes, drafts, screenshots — not published
└── .tmp_edit/          # scratch space for slide-HTML Python patches (gitignored)
```

---

## Compiling the CV

There is **one CV source**, `code/cv.tex`, and it always includes the paper abstracts (2 pages). No short/long toggle: the old `\hideabstracts` mechanism and the `cv_short.tex` wrapper were removed. The website ships this single build in `docs/assets/cv.pdf`.

pdflatex is provided by TinyTeX; it is not on `PATH` and Anaconda shadows it, so always invoke with explicit path + clean `PATH`. Run from the `code/` directory so the `\input{cv.tex}` form resolves.

```bash
TINYTEX="/c/Users/kaizhu/AppData/Roaming/TinyTeX/bin/windows"
cd code

PATH="$TINYTEX:/c/Windows/System32" "$TINYTEX/pdflatex.exe" \
  -interaction=nonstopmode \
  -output-directory="../output" \
  cv.tex
```

After recompiling, sync the PDF: `cp output/cv.pdf docs/assets/cv.pdf`.

### Installing missing LaTeX packages

TinyTeX ships minimal — install on demand via `tlmgr`. `tlmgr.bat` needs the TinyTeX bin dir on `PATH` to locate itself:

```bash
PATH="$TINYTEX:$PATH" "$TINYTEX/tlmgr.bat" install <package>
```

Currently required by `cv.tex`: `fontawesome5`, `parskip`, `ragged2e`, `siunitx`.

---

## Brand system — two cousins, not one identity

Two visual brands live in this repo. They are *cousins* (both quiet, both reject the AI-slop default), not the same identity. Keep them separate.

| | Personal site (incl. reading-group index) | Slide decks |
|---|---|---|
| **Source of truth** | `docs/css/tokens.css` | `docs/skills/slide/assets/slide.tex` |
| **Type** | Lora (display) + Newsreader (body), both serif | Bold Palatino title and subtitle, Latin Modern Sans body |
| **Palette** | Navy `#1D3A6E`, blue accent `#0046AD` | Navy `#17324D`, blue accent `#2563EB` |
| **Surface** | Off-white `#FAF8F3` page, white cards | Pure white, no texture |
| **Register** | Book voice — slow read | Conference house slides — eye-catch at slide pace |

**Rules to hold.**

- **No Inter, anywhere on the site or CV** — body is Newsreader (paired with Lora). Inter / Roboto / Arial / system-ui-only are treated as the AI-slop default.
- **Existing reading-group decks** retain their original slide typography and colors.
- **Slide chrome** uses white, navy and blue. Embedded research figures retain their semantic data colors.
- **Site colors follow `tokens.css`.** Update this description when the tokens change; do not mirror site tokens into slide or figure palettes.
- **No section dividers** in styling — spacing alone separates blocks.
- **Research figures have their own color roles.** Follow `docs/skills/visualization/references/palettes.md` and its shared R definitions: deeper colors for small marks, muted default area fills, and fixed subject identities.

---

## Skill library — `docs/skills/`

**Publication.** Only skills linked under Agent Skills in `docs/resources/index.html` may go to GitHub. The allowlist in `.gitignore` covers the listed files and folders. Keep all other skills and their supporting files in this Google Drive workspace and local installations. Never force-add ignored files, publish a private inventory, or link public pages to local skills. Publish a new skill only on explicit request. Update the Resources listing and allowlist together, review every file in the folder, and check its permalink.

**Local sync.** For any edited skill, including a private one, copy the entrypoint and supporting resources to both `~/.claude/skills/<name>/` and `~/.codex/skills/<name>/`. Map a flat `<name>.md` to `SKILL.md` and preserve folder structure for folder skills. Use explicit file copies and verify content. Preserve unrelated files. For private edits, stop after local sync. For public edits, follow the revision workflow below.

**Public resources.** The slide skill owns deck production. The visualization skill's `guidance/figure-review.md` owns the shared five-agent workflow for new figures and substantial redesigns, including diagrams and slide figures. The agent configuration skill covers project guidance and research repository structure.

**Project guidance upkeep.** When completed work establishes a durable decision or principle, update the relevant guidance here or in its linked documentation. Replace superseded instructions and consolidate overlapping rules; keep exploratory ideas in `notes/` until established. Keep this file concise and current, with detailed rationale in the relevant project notes.

**Revision history.** After each substantial, coherent revision, use the locally installed version-control skill to check and commit only changes intended for publication before starting the next revision. Use descriptive commit messages and preserve unrelated work. At task completion, commit remaining public task changes and push the task's commits to the established remote branch, even if earlier checkpoints left the working tree clean. Honor explicit instructions to defer commits or pushes.

---

## Reading-group decks — `docs/reading_group/`

Each session has a directory under `docs/reading_group/` and a newest-first entry in `docs/reading_group/index.html`. Follow the [slide skill](docs/skills/slide/SKILL.md) for new decks. It produces `slide.pdf` and `slide_presenter.pdf` from one Beamer source. Link the projection PDF from the index. Keep speaker notes and preparation files outside the publishing root unless their publication is requested. Reserve the Hokusai wave for the personal site.

For existing Reveal.js decks, preserve the embedded figures and press-N notes overlay. Inspect text with targeted searches that skip data URIs. Use a one-shot Python patch in `.tmp_edit/` for edits to large embedded decks and remove the patch afterward. Keep speaking cues in `<aside class="notes">`.

---

## GitHub Pages setup

- Publishing source: `docs/` folder on `main` branch
- Settings → Pages → Source: Deploy from branch → `main` / `docs`
- Jekyll auto-publishes; no build step in this repo

---

## Do not commit

- `.claude/` — Claude Code state, worktrees, settings.local.json
- `.tmp_edit/` — scratch Python patches for slide HTML
- `bash.exe.stackdump` and `docs/skills/bash.exe.stackdump` — Cygwin/MSYS keeps spawning these; safe to delete on sight
- `output/` LaTeX intermediates (`.aux`, `.log`, `.synctex.gz`) — only `output/cv.pdf` matters and it is copied into `docs/assets/`
- `notes/` working PDFs, TeX scratch, screenshots — not published

Keep unlisted skills out of every commit. If any of the above show up in `git status`, do not stage them. `git add -A` and `git add .` are forbidden because they sweep these in.

---

## Site editing micro-tasks

- **Add a profile photo.** Place `photo.jpg` in `docs/assets/`; in `docs/index.html`, remove the `<div class="photo-placeholder">KG</div>` line and uncomment the `<img src="assets/photo.jpg" ...>` line below it.
- **Update LinkedIn URL.** In `docs/index.html`, replace `YOUR-LINKEDIN-HANDLE` with the actual handle.
- **Add a new paper.** Copy an existing `.paper` div block in `docs/index.html`; update title, authors, abstract, tags, venue.
- **Add a new reading-group session.** Put `slide.pdf` in `docs/reading_group/<YYYYMMDD>_<slug>/` and link it from a `session-card` at the top of the reading-group index.

---

## VS Code LaTeX preview

LaTeX Workshop is configured in VS Code settings to use TinyTeX pdflatex directly (bypassing the latexmk default and the Anaconda PATH issue). Output directory is set to `output/`.
