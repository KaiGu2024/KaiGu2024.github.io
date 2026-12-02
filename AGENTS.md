# Personal Academic Website — AGENTS.md

## Project Overview

Personal academic website for Kai Gu (PhD student in Marketing, Bocconi University), hosted on GitHub Pages at `kaigu.github.io`. The repo has three concerns, in order of weight:

1. **The website itself** — `docs/` is the Jekyll publishing root. Bio, papers, CV, reading group, skill library, learning materials.
2. **A published agent skill library** — `docs/skills/` doubles as on-site documentation and the user's own active skills. Skill updates automatically trigger explicit file-copy syncs to `~/.claude/skills/` and `~/.codex/skills/` and a Git push at task completion.
3. **Reading-group Reveal.js decks** — `docs/reading_group/<session>/` produced via the `slide` skill, brand-aligned (blue-white academic), with embedded base64 figures and the press-N speaker-notes overlay.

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
│   └── reading_group/  # Reveal.js decks (see "Reading-group decks" below)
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
| **Source of truth** | `docs/css/tokens.css` | `docs/skills/slide/references/aesthetics.md` |
| **Type** | Lora (display) + Newsreader (body), both serif | Plus Jakarta Sans throughout (sans), Source Serif 4 for math |
| **Palette** | Navy `#1D3A6E`, blue accent `#0046AD` | Academic blue `#234E96`, electric blue accent `#0046AD` |
| **Surface** | Off-white `#FAF8F3` page, white cards | Pure white, no texture |
| **Register** | Book voice — slow read | Conference house slides — eye-catch at slide pace |

**Rules to hold.**

- **No Inter, anywhere on the site or CV** — body is Newsreader (paired with Lora). Inter / Roboto / Arial / system-ui-only are treated as the AI-slop default.
- **Slide-context exception.** Plus Jakarta Sans is allowed in slide decks only. Slides need eye-catch sans-serif; the site rule does not transfer.
- **Slide chrome uses cool surfaces and decoration.** Embedded research figures retain their semantic data colors; the slide specification owns warning/tip tokens.
- **Site colors follow `tokens.css`.** Update this description when the tokens change; do not mirror site tokens into slide or figure palettes.
- **No section dividers** in styling — spacing alone separates blocks.
- **Research figures have their own color roles.** Follow `docs/skills/visualization/references/palettes.md` and its shared R definitions: deeper colors for small marks, muted default area fills, and fixed subject identities. Conceptual-diagram colors and shapes belong to `docs/skills/conceptual-framework/references/visual-spec.md`.

---

## Skill library — `docs/skills/`

The skill files in `docs/skills/` are simultaneously (a) documentation rendered by Jekyll on the site and (b) the user's active agent skills. They are kept in sync by explicit file copies, not symlinks. For skills installed in both Claude Code and Codex, sync the entrypoint and supporting references to both locations and verify matching content.

**Automatic sync workflow.** After editing any skill entrypoint or supporting resource under `docs/skills/`, sync the updated skill to both Claude Code and Codex without waiting for a separate request:

```bash
# Single-file skill
cp docs/skills/<name>.md ~/.claude/skills/<name>/SKILL.md

# Report folder-skill with optional references
cp docs/skills/report/SKILL.md ~/.claude/skills/report/SKILL.md
cp docs/skills/report/references/*.md ~/.claude/skills/report/references/

# Folder-skill (copy references only when present)
cp docs/skills/<name>/SKILL.md ~/.claude/skills/<name>/SKILL.md
cp docs/skills/<name>/references/*.md ~/.claude/skills/<name>/references/
```

The same layout applies under `~/.codex/skills/`. Copy the entrypoint and supporting resources (including references, guidance, assets, and scripts when present) as explicit files without deleting destination directories or unrelated resources. Verify matching content in both installed copies. At task completion, automatically commit and push the skill changes to the established remote branch using the revision-history workflow below; sync and push are part of completing a skill update, not optional follow-up offers. Honor explicit instructions to defer syncing, committing, or pushing. Never assume the user has Jekyll preview running; they read changes on the actual site after push.

**Folder-skills** (`SKILL.md` with optional supporting resources):
- `paper-reading/` — Markdown reading notes from a research article; adapts the slide report-mode content map, with source locators and critical discussion. No supporting files required.
- `report/`: structured analysis reports with optional empirical-validity and benchmark references
- `slide/` — Reveal.js deck generation
- `visualization/` — R + ggplot2 publication figures; `guidance/figure-review.md` owns the shared five-agent workflow for new figures and substantial redesigns, including conceptual diagrams and figures drawn for slides
- `tables/` — journal-convention + design-principles table formatting (sibling to `visualization/`)
- `paper-review/` — multi-agent referee report
- `did/` — DiD design, diagnosis, and heterogeneous effects. `guidance/null-and-heterogeneous-effects.md` covers null averages and subgroup contrasts. `guidance/continuous-moderators.md` covers conditional effect curves and simultaneous inference over moderator ranges. [Panel inference](docs/skills/did/guidance/panel-inference.md) covers interval selection, R implementations, and reporting.
- `paper-writing/` — drafting + journal-voice polish for the main text; read both `references/main-text.md` and `references/academic-voice.md` by default, then the relevant section guide. Prose defaults to one main message per sentence, one governing point per paragraph, purposeful transitions, and direct claims with meaningful scope preserved. Journal-voice adaptation is optional; `guidance/prose-revision-examples.md` supplies worked examples. Sibling to `appendix/` (which owns the appendix/supplementary materials)
- `appendix/` — traces each manuscript claim that needs deferred support to an appendix item, then checks its typed statements against project evidence and literature. Audits consistency within and across both documents. Draft one consolidated appendix of about 15 pages (20 maximum) using the paper-writing guidance on direct claims and meaningful qualifications.
- `agent-configuration/` — create and maintain project agent guidance as durable decisions and lessons emerge, replacing stale instructions. [Research repository structure](docs/skills/agent-configuration/references/docs-layers.md) defines separate code, data, writing, deliverable, and assembled replication directories for research projects. `references/source-protection.md` defines build-cleanup boundaries; `references/general-principles.md` explains the core task rule for writing and coding and the optional coding principles.

- `conceptual-framework/` is a folder skill for source-grounded conceptual-framework figures from papers, with construct/measurement semantics and diagram-specific export audits.

**Flat skills** (single `.md`): `analysis-cleanup`, `ai-disclosure-block`, `big-data-processing`, `brainstorm`, `codebook-generator`, `eda`, `literature-review`, `llm-annotation`, `preregistration`, `replication-readme`, `revision-plan`, `skill-creator`, `username-dossier`, `verify-citations`, `version-control`, `web-access`, `web-scraping`.

**Project guidance upkeep.** When completed work establishes a durable decision or principle, update the relevant guidance here or in its linked documentation. Replace superseded instructions and consolidate overlapping rules; keep exploratory ideas in `notes/` until established. Keep this file concise and current, with detailed rationale in the relevant project notes.

**Revision history.** After each substantial, coherent revision, use the [version-control skill](docs/skills/version-control.md) to check and commit the task's changes locally before starting the next revision. Use descriptive commit messages and preserve unrelated work. At task completion, commit remaining task changes and push the task's commits to the established remote branch, even if earlier checkpoints left the working tree clean. Honor explicit instructions to defer commits or pushes.

---

## Reading-group decks — `docs/reading_group/`

Each session lives in its own directory; the index at `docs/reading_group/index.html` lists all sessions (newest first). Decks are Reveal.js HTML built via the `slide` skill, self-contained (CSS inline, figures base64-embedded), and ship blue-white per the slide brand.

**Conventions baked into the `slide` skill that affect this repo specifically.**

- **Editing base64-laden HTML** — never `Read` or `Edit` a slide HTML after multiple figures are embedded (a single full-resolution PNG data URI is 30–80k tokens, which trips Read's 25k-token cap). Instead, drop a one-shot Python patch in `.tmp_edit/` and run it. The `.tmp_edit/` directory is scratch — write, run, delete.
- **Inspecting structure without choking** — `Grep` on text content works; raw `print` of the file does not. Use the line-skip pattern documented in `docs/skills/slide/SKILL.md` → "Agent process notes".
- **Press-N speaker notes** — use `<aside class="notes">` for brief speaking cues. Explain each substantive visible element and anchor planned claims in the slide. Orient listeners to axes or table headings before interpreting results. The template rebinds key 78 to toggle `body.show-notes`; see the overlay CSS in `aesthetics.md` §7 and the [report-mode notes guide](docs/skills/slide/references/speaker-notes.md).
- **No Hokusai wave on slides** — that signature belongs to the personal-site brand only. Slides use a single electric-blue underline on the title-slide h2 as their accent moment.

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

If any of the above show up in `git status`, do not stage them. `git add -A` and `git add .` are forbidden because they sweep these in.

---

## Site editing micro-tasks

- **Add a profile photo.** Place `photo.jpg` in `docs/assets/`; in `docs/index.html`, remove the `<div class="photo-placeholder">KG</div>` line and uncomment the `<img src="assets/photo.jpg" ...>` line below it.
- **Update LinkedIn URL.** In `docs/index.html`, replace `YOUR-LINKEDIN-HANDLE` with the actual handle.
- **Add a new paper.** Copy an existing `.paper` div block in `docs/index.html`; update title, authors, abstract, tags, venue.
- **Add a new reading-group session.** Create `docs/reading_group/<YYYYMMDD>_<slug>/`, drop the deck inside, and add a `<a class="session-card">` block at the top of `docs/reading_group/index.html`. Keep newest-first ordering.

---

## VS Code LaTeX preview

LaTeX Workshop is configured in VS Code settings to use TinyTeX pdflatex directly (bypassing the latexmk default and the Anaconda PATH issue). Output directory is set to `output/`.
