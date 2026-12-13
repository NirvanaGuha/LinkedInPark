# Command Reference

Render this when the user runs `/linkedinpark help`. Keep concise.

---

**LinkedInPark — LinkedIn voice skill**

Commands:

- `/linkedinpark help` — show this command list.
- `/linkedinpark <name>` — activate that persona. First time: creates the folder and offers to run onboarding.
- `/linkedinpark onboard` — run the 20–30 min persona interview for the active user.
- `/linkedinpark onboard <name>` — create `<name>`, activate, and run the interview.
- `/linkedinpark` — generate a post for the active user (ratio-aware).
- `/linkedinpark <type>` — force a post type (personal / work / thought-leadership / educational / promotional).
- `/linkedinpark daily` — one-shot: ask what's new today, then draft today's post.
- `/linkedinpark regenerate` — redraft the last post.
- `/linkedinpark regenerate <feedback>` — redraft with steering. Example: `/linkedinpark regenerate less corporate, shorter, add a question at the end.`
- `/linkedinpark calendar` — show ratio tracker and recommended next type.
- `/linkedinpark edit` — open active user's persona for editing.
- `/linkedinpark list` — show all personas on this install.
- `/linkedinpark connect git <path>` — add a local repo as a POV source. Read-only, abstract themes only — see the one-line rules shown on connect.
- `/linkedinpark disconnect git <path>` — remove a git source.
- `/linkedinpark schedule [HH:MM]` — schedule recurring daily run (default 08:30 local). Drafts land in `~/.linkedinpark/inbox/` with a system notification.
- `/linkedinpark unschedule` — cancel the recurring schedule.
- `/linkedinpark inbox` — list pending-review drafts from scheduled runs. `/linkedinpark inbox <date>` opens one; `accept` / `reject` / `regenerate <feedback>` / `cleanup` for the actions.
- `/linkedinpark image [<date>] [--variant <name>]` — render the last post (or a given draft) as an animated GIF (portrait 1080×1350, inside LinkedIn's <5 MB / <400-frame envelope). Auto-picks from 14 infographic types by the post's POV (stat, line-chart, bar-chart, comparison, steps, flowchart, cycle, timeline, layers, funnel, venn, matrix, spectrum, grid); override with `--variant <type>`, or pass a `.png` output for a static frame.
- `/linkedinpark brand` — view the active persona's visual identity. First run auto-derives colors, palette, and fonts from the persona's archetype + tone; `/linkedinpark brand setup` runs the explicit interview to set them by hand.
- `/linkedinpark recover` — restore persona data from past Claude session logs (use after an upgrade that wiped your data, e.g. `amskills update` from v1.0.x).
- `/linkedinpark update` — check for a newer release and upgrade in place. Persona data is never touched.
- `/linkedinpark version` — print installed version, skill path, and data root.
- `/linkedinpark frameworks` — browse the 20-framework catalog and 13-hook library. `/linkedinpark frameworks <name>` for a single framework's full spec.

Output is always copy-ready LinkedIn post text. LinkedInPark never posts on your behalf.

Quick start:

1. `/linkedinpark <your-name>`
2. `/linkedinpark onboard`
3. `/linkedinpark daily` (or `/linkedinpark schedule` to automate)
