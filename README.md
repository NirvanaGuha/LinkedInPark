# LinkedInPark

[![Release](https://img.shields.io/github/v/release/NirvanaGuha/LinkedInPark?style=for-the-badge&color=blue)](https://github.com/NirvanaGuha/LinkedInPark/releases)
[![12 Archetypes](https://img.shields.io/badge/archetypes-12-purple?style=for-the-badge)](./skill/references/brand-archetypes.md)
[![4-D Tone Model](https://img.shields.io/badge/tone_model-NN%2Fg-green?style=for-the-badge)](./skill/references/tone-spectrum.md)
[![License](https://img.shields.io/github/license/NirvanaGuha/LinkedInPark?style=for-the-badge&color=green)](./LICENSE)

[![npm](https://img.shields.io/npm/v/linkedinpark?style=flat-square&logo=npm&label=CLI)](https://www.npmjs.com/package/linkedinpark)
[![npm downloads](https://img.shields.io/npm/dm/linkedinpark?style=flat-square&label=downloads)](https://www.npmjs.com/package/linkedinpark)
[![GitHub stars](https://img.shields.io/github/stars/NirvanaGuha/LinkedInPark?style=flat-square&logo=github)](https://github.com/NirvanaGuha/LinkedInPark/stargazers)

**An open-source Claude skill that builds a unique, consistent LinkedIn voice — for yourself, or for your whole team.**

LinkedInPark runs a 20-minute framework-driven interview, pins your voice to proven personality models (Jungian brand archetypes + the Nielsen Norman 4-D tone-of-voice model + contrarian-belief elicitation), and generates ready-to-publish LinkedIn posts across a balanced content mix — each paired with a matching animated infographic. Copy-ready, and yours to publish — LinkedInPark never posts on your behalf.

Your voice, parked in one place. LinkedInPark weighs every draft against your persona and refuses to ship anything that doesn't sound like you.

> **Formerly Thoth.** Same skill, new name, as of v2.0. `/thoth` still works as an alias, and your personas move from `~/.thoth/` to `~/.linkedinpark/` automatically (a symlink is left at the old path). Old `github.com/NirvanaGuha/thoth` links redirect here.

---

## What's new in v2.0

- **Thoth is now LinkedInPark.** New name, new command (`/linkedinpark`), new npm package (`npx linkedinpark`), new data folder (`~/.linkedinpark/`). Nothing about how it writes has changed.
- **Zero-touch upgrade.** On first run, existing personas at `~/.thoth/` are moved to `~/.linkedinpark/` and a symlink is left behind, so scripts or cron jobs that read the old path keep working. The installers also remove the old `skills/thoth` folder so two copies don't compete.
- **`/thoth` still works.** The old command is kept as an alias, and the installers accept the old `THOTH_*` env vars.

## What's new in v1.6

- **Enneagram onboarding.** The interview now captures your Enneagram — upload or paste your test results (Truity, Enneagram Institute, Crystal, 16Personalities-style) and LinkedInPark pulls out the type, wing, subtype, and core motivation/fear, then translates them into a concrete voice instruction. No test? A 90-second mini-assessment fills in, or skip it. The result grounds your voice in *why* you write, not just how you sound.
- **Infographics, now hands-free.** `/linkedinpark` analyzes each post, picks the best-fit template, and renders the GIF in the same turn as the text — no extra prompt, no waiting. Opt out with `--no-image`.
- **Smarter template picks.** Killed the `grid-card` over-bias — the generator now rules out order, comparison, number/trend, and structure shapes before falling back to the N×2 grid, and varies templates across posts.

## What's new in v1.5

- **Animated infographics.** Every post now ships with a matching animated GIF (portrait 1080×1350, inside LinkedIn's <5MB / <400-frame envelope). `/linkedinpark` auto-attaches one; opt out with `--no-image`. Pass a `.png` output for a static frame.
- **14-template library.** stat, line-chart, bar-chart, comparison, steps, flowchart, cycle, timeline, layers, funnel, venn, matrix, spectrum, grid — the generator auto-picks the best fit from the post's point of view (a number → stat, a trend → line-chart, a contrast → bar-chart, depth → layers, …).
- **Auto-derived brand.** `/linkedinpark brand` now derives a persona's colours, 5-swatch palette, fonts, and card style from their archetype + tone — no interview. `/linkedinpark brand setup` is the explicit-colour override.
- **Renderer pipeline.** `puppeteer-core` + your system Chrome (no Chromium download); GSAP timelines are captured frame-by-frame and encoded with `gifski` (or an `ffmpeg` fallback). First run installs deps into `~/.linkedinpark/cache/`.
- **Coming next:** document/PDF posts and native image carousels — same renderer; the framework catalog already gives us slide structure for free.

See [CHANGELOG.md](./CHANGELOG.md) for the full release history.

---

## What LinkedInPark actually does

```
+-----------------------------------------------------------------------------+
|  /linkedinpark onboard                                                             |
+-----------------------------------------------------------------------------+
|                                                                             |
|  20-MINUTE INTERVIEW                                                        |
|     Section 1 - Role & Audience           2 min                             |
|     Section 2 - Archetype pinning         6 min   (12 archetypes)           |
|     Section 3 - Enneagram profile         3 min   (optional, upload test)   |
|     Section 4 - Tone calibration          4 min   (4-D spectrum)            |
|     Section 5 - Hot takes & anti-voice    6 min                             |
|     Section 6 - Pillar topics             4 min                             |
|     Section 7 - Handoffs & preferences    2 min                             |
|                                                                             |
|  OUTPUT: personas/<you>/persona.md                                          |
|     archetype.dominant:   sage                                              |
|     archetype.secondary:  creator                                           |
|     enneagram.type:       5  (Investigator, 5w4, sp)                        |
|     enneagram.voice_implications: "depth + evidence, pull reader in"        |
|     tone.formal_casual:               3                                     |
|     tone.serious_funny:               2                                     |
|     tone.respectful_irreverent:       3                                     |
|     tone.matter_of_fact_enthusiastic: 2                                     |
|     anti_voice:                                                             |
|       - "Posts that start with 'Excited to share...'"                       |
|       - "Humble-brags disguised as lessons"                                 |
|     contrarian_beliefs:                                                     |
|       - belief: "Open rate is the wrong metric for push"                    |
|         support: "We've seen 4x retention from non-openers"                 |
|         would_change_mind: "Better attribution disproving recall value"     |
|     pillar_topics:                                                          |
|       - push notification strategy                                          |
|       - frontend engineering for visual canvases                            |
|       - lifecycle marketing automation                                      |
|                                                                             |
+-----------------------------------------------------------------------------+
                              |
                              v
+-----------------------------------------------------------------------------+
|  /linkedinpark                                                                     |
+-----------------------------------------------------------------------------+
|  Picks next post type using 30/25/20/15/10 ratio gap                        |
|  Pulls from pillar topics + recent inputs + (optional) git themes           |
|  Drafts in your voice via story-arc + post-type frameworks                  |
|  Runs voice-check against your archetype, tone targets, and anti-voice      |
|  Outputs copy-ready LinkedIn post text                                      |
+-----------------------------------------------------------------------------+
```

---

## The content mix

LinkedInPark rotates across five post types over a rolling 20-post window:

| % | Type | Purpose |
|---|---|---|
| **30%** | **Personal** | Humanizes you. Earns the right to post about work. |
| **25%** | **Work** | Shows what you actually do. Credibility by demonstration. |
| **20%** | **Thought-leadership** | Your takes. Contrarian beliefs grounded in experience. |
| **15%** | **Educational** | Pure teaching. "Here's how X works." |
| **10%** | **Promotional** | Direct product / service / case study promotion. |

The mix is enforced automatically. `/linkedinpark calendar` shows your actual ratio vs. targets and tells you what's next.

---

## The 12 archetypes (dominant + secondary)

| # | Archetype | Signature on LinkedIn |
|---|---|---|
| 1 | Hero | Triumph over a specific, named challenge |
| 2 | Outlaw | Contrarian takes on industry orthodoxy |
| 3 | Magician | Reveals the invisible mechanism — "here's the trick" |
| 4 | Everyman | Plainspoken, relatable, honest about what's hard |
| 5 | Lover | Warm, sensory, writes about what they love |
| 6 | Jester | Makes a serious point by refusing to be serious |
| 7 | Caregiver | Service-oriented, writes to help |
| 8 | Creator | Obsessed with craft, shows the iterative work |
| 9 | Ruler | Strategic, systems-minded, accountable authority |
| 10 | Innocent | Quiet wonder, unguarded, optimistic without naivety |
| 11 | Sage | Analytical, cites evidence, slow before confident |
| 12 | Explorer | Writes from the road — curiosity, pattern-spotting |

Onboarding pins one **dominant** archetype (≈70% of your voice) and a **secondary** (shades the remaining ≈30%). LinkedInPark always picks from two different orientations so the voice has dimension.

Full archetype guide: [skill/references/brand-archetypes.md](./skill/references/brand-archetypes.md)

---

## The 4-D tone spectrum (Nielsen Norman)

```
    Formal  <---------------->  Casual
   Serious  <---------------->  Funny
Respectful  <---------------->  Irreverent
   Matter-  <---------------->  Enthusiastic
  of-fact
```

Each axis is a 1–5 target. You can set drift rules per post type (e.g. "+1 casual on Personal posts"). LinkedInPark scores every draft against your targets and rewrites before emitting if any axis drifts ±2 or more.

Full model: [skill/references/tone-spectrum.md](./skill/references/tone-spectrum.md)

---

## Installation

### Option 1 — One-line installer (fastest, no Node required)

```sh
curl -fsSL https://raw.githubusercontent.com/NirvanaGuha/LinkedInPark/main/install.sh | bash
```

Installs to `~/.claude/skills/linkedinpark/`. Respects these env vars:

```sh
LINKEDINPARK_AI=codex      LINKEDINPARK_SCOPE=local     LINKEDINPARK_REF=v1.5.0
```
`LINKEDINPARK_AI` accepts `claude` (default), `cursor`, `windsurf`, or `codex` (→ `~/.codex/skills/linkedinpark`).

### Option 2 — npx (recommended for Node users)

```sh
npx linkedinpark init                   # default: user-global, Claude
npx linkedinpark init --local           # project-local (./.claude/skills/linkedinpark)
npx linkedinpark init --ai cursor       # Cursor
npx linkedinpark init --ai codex        # OpenAI Codex (→ ~/.codex/skills/linkedinpark)
npx linkedinpark update                 # pull latest — your personas in ~/.linkedinpark/ are untouched
npx linkedinpark uninstall              # remove the skill — your personas in ~/.linkedinpark/ are kept
```

Or install the CLI globally:

```sh
npm install -g linkedinpark
linkedinpark init
```

### Option 3 — Claude plugin marketplace (Claude Code)

```
/plugin marketplace add NirvanaGuha/LinkedInPark
/plugin install linkedinpark@linkedinpark
```

### Option 4 — Manual

```sh
git clone https://github.com/NirvanaGuha/LinkedInPark.git
cp -r linkedinpark/skill ~/.claude/skills/linkedinpark
```

Works with Claude Code, Claude Desktop, Cowork, Cursor, Windsurf, and OpenAI Codex — anywhere that supports standard `.claude/skills/`-style skills.

---

## Quick start

After installing, in Claude:

```
/linkedinpark <your-name>     # activate and scaffold your persona folder
/linkedinpark onboard         # run the 20-minute interview
/linkedinpark                 # generate your first post
/linkedinpark daily           # one-shot "what happened today?" flow
/linkedinpark schedule 08:30  # automate the daily flow at 8:30 local
/linkedinpark help            # full command list
```

### All commands

| Command | What it does |
|---|---|
| `/linkedinpark help` | Show the command list. |
| `/linkedinpark <name>` | Activate a persona. Subsequent commands run for this user. |
| `/linkedinpark onboard [name]` | Run the 20-min persona interview. |
| `/linkedinpark` | Generate a post (ratio-aware post-type selection). |
| `/linkedinpark <type>` | Force a post type (`personal`, `work`, `thought-leadership`, `educational`, `promotional`). |
| `/linkedinpark daily` | One-shot daily flow: ask what's new, draft today's post. |
| `/linkedinpark regenerate [feedback]` | Redraft the last post, optionally with steering. |
| `/linkedinpark calendar` | Show the ratio tracker — actual vs. target, what's next. |
| `/linkedinpark edit` | Edit the active persona. |
| `/linkedinpark list` | Show all personas on this install. |
| `/linkedinpark connect git <path>` | Add a local repo as a POV source (abstract themes only, strict redaction). |
| `/linkedinpark disconnect git <path>` | Remove a git source. |
| `/linkedinpark schedule [HH:MM]` | Set up a recurring daily run that writes a draft to `~/.linkedinpark/inbox/` and pings you with a system notification. Default 08:30 local. |
| `/linkedinpark unschedule` | Cancel the recurring schedule. |
| `/linkedinpark inbox` | List pending-review drafts from scheduled runs. `/linkedinpark inbox <date>` opens one; `accept` / `reject` / `regenerate` decides its fate. Drafts only count toward your content-mix ratio after you accept them. |
| `/linkedinpark image [<date>] [--variant <name>]` | Render the post as an animated GIF (portrait 1080×1350, inside LinkedIn's animation envelope). Auto-picks the best-fit template from 14 by the post's POV; override with `--variant`, or pass a `.png` output for a static frame. Brand-aware (uses your persona's `brand.yaml`). |
| `/linkedinpark brand` | View the active persona's visual identity (auto-derived from their archetype + tone on first use). `/linkedinpark brand setup` walks the explicit interview to set colours, font, handle by hand. |
| `/linkedinpark recover` | Restore personas from past Claude session logs after an upgrade wiped your data. |
| `/linkedinpark update` | Check for a newer LinkedInPark release and upgrade in place. Persona data is not touched. |
| `/linkedinpark version` | Print the installed LinkedInPark version and where the skill + data live. |
| `/linkedinpark frameworks` | Browse the framework catalog (20 frameworks × 5 post types) and the 13-pattern hook library. `/linkedinpark frameworks <name>` for a single framework's full spec. |

---

## Example prompts

```
/linkedinpark nirvana                         # activate Nirvana's persona
/linkedinpark                                 # draft a post, ratio-aware

/linkedinpark regenerate shorter, less corporate, add a question at the end

/linkedinpark thought-leadership              # force a Thought-leadership post

/linkedinpark daily                           # "anything interesting today?" flow

/linkedinpark calendar                        # see where you're light on post types
```

### What `/linkedinpark calendar` looks like

```
LinkedInPark — content calendar for nirvana
Window: last 20 posts

Target    Actual   Type                       Status
30%       32%      Personal                   on target
25%       21%      Work                       slightly under
20%       25%      Thought-leadership         overrepresented
15%       12%      Educational                slightly under
10%        5%      Promotional                underrepresented

Next up: Promotional — 5% behind target.
```

---

## Multi-user support (teams / agencies)

A single install supports any number of personas. Families, teams, and agencies can share one LinkedInPark with a persona per person:

```
/linkedinpark nirvana        # switch to Nirvana's voice
/linkedinpark                # draft for Nirvana

/linkedinpark rakesh         # switch to Rakesh
/linkedinpark                # draft for Rakesh
```

Personas live at `~/.linkedinpark/personas/<name>/` — each has its own voice file, pillar topics, post history, and recent inputs. The active persona is stored in `~/.linkedinpark/personas/.active`. For per-project setups (e.g. a team checking personas into a repo), create `./.linkedinpark/` in the project root and LinkedInPark will use it instead.

> **Note:** persona data lives **outside** the skill folder (`~/.claude/skills/linkedinpark/`) so you can grant blanket read/write to your persona data without exposing Claude's own config files. If you're upgrading from a pre-v1.1 install, the first `/linkedinpark ...` command after upgrade will offer to migrate your existing personas from the old location.

---

## Git as a POV source (optional, strictly sandboxed)

`/linkedinpark connect git <path>` lets LinkedInPark read a local repo's commit history **to understand what you're working on** — for topic and voice seeding. Hard rules:

- Never names the repository.
- Never quotes code, file paths, variable names, or commit messages verbatim.
- Never promotes the product being built.
- Skips commits touching auth, credentials, or security.
- Runs a 5-check redaction pass before emitting any post that touched git context.

Full rules: [skill/references/git-safety.md](./skill/references/git-safety.md). The constraint is the feature — your LinkedIn voice stays yours, not an extended ad for your employer's roadmap.

---

## How it works

```
┌────────────────────────────────────────────────────────────┐
│  1. ACTIVATE                                               │
│     /linkedinpark <name> → personas/.active ← <name>              │
└────────────────────────────────────────────────────────────┘
                            │
                            ▼
┌────────────────────────────────────────────────────────────┐
│  2. PICK POST TYPE                                         │
│     Read history.yaml → compute 20-post ratio gap          │
│     Select type with largest negative gap                  │
│     Respect recency: never pick the same type twice        │
│     in a row unless gap > 10pp                             │
└────────────────────────────────────────────────────────────┘
                            │
                            ▼
┌────────────────────────────────────────────────────────────┐
│  3. SELECT TOPIC                                           │
│     Rotate through pillar_topics                           │
│     Weight today's recent.md entries heavily               │
│     (if connected) synthesize git log into abstract        │
│     themes — NEVER repo names, paths, or code              │
└────────────────────────────────────────────────────────────┘
                            │
                            ▼
┌────────────────────────────────────────────────────────────┐
│  4. DRAFT                                                  │
│     Apply archetype + tone targets                         │
│     Apply post-type template + story arc                   │
│     (classic / frame-break / quiet-reveal)                 │
└────────────────────────────────────────────────────────────┘
                            │
                            ▼
┌────────────────────────────────────────────────────────────┐
│  5. VOICE CHECK (mandatory before emit)                    │
│     ✓ sounds like dominant archetype + secondary           │
│     ✓ all 4 tone axes within ±1 of target                  │
│     ✓ no opener clichés                                    │
│     ✓ at least one concrete detail                         │
│     ✓ no matches against anti_voice patterns               │
│     ✓ length in type's Min–Max window                      │
│     ✓ if git-seeded: redaction check passes                │
└────────────────────────────────────────────────────────────┘
                            │
                            ▼
┌────────────────────────────────────────────────────────────┐
│  6. EMIT + LOG                                             │
│     Output copy-ready text                                 │
│     Append to history.yaml                                 │
│     Save to last-post.md for /linkedinpark regenerate             │
└────────────────────────────────────────────────────────────┘
```

---

## Repository layout

```
linkedinpark/
├── .claude-plugin/              # Plugin marketplace metadata
│   └── plugin.json
├── .github/workflows/           # CI (publishes CLI on release)
│   └── publish.yml
├── cli/                         # npm package (linkedinpark CLI)
│   ├── package.json
│   ├── bin/linkedinpark.js             # zero-deps installer
│   ├── assets/skill/            # bundled skill for --offline installs
│   └── README.md
├── skill/                       # THE skill — copied to ~/.claude/skills/linkedinpark
│   ├── SKILL.md
│   ├── references/
│   │   ├── brand-archetypes.md
│   │   ├── tone-spectrum.md
│   │   ├── hot-take-exercises.md
│   │   ├── onboarding-interview.md
│   │   ├── content-mix.md
│   │   ├── post-types.md
│   │   ├── hook-patterns.md
│   │   ├── story-arcs.md
│   │   ├── git-safety.md
│   │   ├── example-posts.md
│   │   ├── persona-template.md
│   │   ├── brand-template.md
│   │   └── commands.md
│   ├── templates/
│   │   └── single-image/        # 14 animated infographic templates + _shared kit (tokens, base, components, motion)
│   ├── personas/                # template only — real persona data lives in ~/.linkedinpark/
│   │   └── README.md
│   └── scripts/                 # render.js (GIF renderer), derive-brand.js, recover.js
├── install.sh                   # curl | bash installer
├── skill.json                   # skill metadata
├── CLAUDE.md                    # dev guide
├── CONTRIBUTING.md
├── LICENSE
└── README.md                    # this file
```

---

## Hard rules (never violated)

1. Never publishes on your behalf. Output is text.
2. Never names a connected git repo, quotes code, or promotes the product being built.
3. Never fabricates specifics (numbers, people, events) not in your persona or inputs.
4. Never starts a post with a LinkedIn cliché ("Excited to share", "I'm humbled to announce").
5. Never uses more than 4 hashtags. Never tags people for engagement bait.
6. Never drifts from your documented archetype and tone.

If the draft trips any rule, LinkedInPark rewrites. If it can't rewrite to pass, it tells you why.

---

## Privacy

Everything stays on your machine. LinkedInPark writes to `~/.linkedinpark/personas/` (or `./.linkedinpark/personas/` in a project that opts into local mode) and nowhere else. It does not transmit persona data, post history, or inputs anywhere. No telemetry.

To back up: copy `~/.linkedinpark/`. To migrate machines: copy `~/.linkedinpark/` to the new install. The skill code itself at `~/.claude/skills/linkedinpark/` is reinstalled cleanly on the new machine — only the data root needs copying.

---

## Changelog

Full version history is in [CHANGELOG.md](./CHANGELOG.md). Recent highlights:

- **v1.5.0** — Animated infographics. Every post pairs with an auto-generated GIF, picked from a 14-template library by the post's point of view. Per-persona brand (colours, palette, fonts) is now auto-derived from archetype + tone.
- **v1.4.0** — Visual rendering (MVP). `/linkedinpark image` produces 1200×1200 brand-aware PNG cards from any post — quote, stat, or headline variants, auto-picked from content. `/linkedinpark brand` to set up your persona's visual identity.
- **v1.3.0** — Standuply-shaped daily flow. `/linkedinpark schedule` now drops drafts in `~/.linkedinpark/inbox/` with a system notification; `/linkedinpark inbox` to review, accept, regenerate, or reject. Drafts only count toward your ratio after you accept them.
- **v1.2.0** — Framework catalog (20 frameworks across 5 types) + hook pattern library (13 patterns) + `/linkedinpark frameworks` command. Every generated post now picks a named framework and hook with rotation.
- **v1.1.3** — Ship `CHANGELOG.md`; add "What's new" highlights to the README.
- **v1.1.2** — `/linkedinpark update` and `/linkedinpark version` commands.
- **v1.1.1** — `/linkedinpark recover`; install-time legacy-persona rescue for `install.sh` and `npx`.
- **v1.1.0** — Persona data relocated to `~/.linkedinpark/` (outside the skill folder).
- **v1.0.3** — Skip pax/long-name tar headers in the CLI installer.
- **v1.0.0** — Initial release.

To upgrade an existing install, just run `/linkedinpark update` from inside Claude.

---

## Contributing

PRs welcome. See [CONTRIBUTING.md](./CONTRIBUTING.md) and [CLAUDE.md](./CLAUDE.md) (the dev guide).

High-value contributions:
- New archetype example-posts (see `skill/references/example-posts.md` for format).
- Translations of the onboarding interview.
- Adapters for other AI tools (`--ai` targets beyond Claude/Cursor/Windsurf).

---

## Credits

- **Brand archetypes** — Carol S. Pearson & Margaret Mark, *The Hero and the Outlaw* (2001), building on C.G. Jung.
- **Tone of voice model** — Kate Moran et al., Nielsen Norman Group UX research.
- **Story-arc and copy frameworks** — Six Thinking Hats (de Bono), Ghost/Truth/Lie/Happy Ending (classic copywriting canon).

---

## License

[MIT](./LICENSE).
