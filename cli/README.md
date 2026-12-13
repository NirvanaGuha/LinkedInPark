# linkedinpark (CLI)

The npx-installable CLI for the [LinkedInPark](https://github.com/NirvanaGuha/LinkedInPark) Claude skill.

## Install

```sh
npx linkedinpark init          # simplest — installs to ~/.claude/skills/linkedinpark
npm install -g linkedinpark    # or install the CLI globally, then run `linkedinpark init`
```

## Commands

```
linkedinpark init [--ai claude|cursor|windsurf] [--local] [--offline] [--force]
linkedinpark update                    # pull latest, preserving personas/
linkedinpark uninstall [--force]       # remove the skill
linkedinpark list                      # show installs + personas
linkedinpark versions                  # list released versions
linkedinpark help
```

See [the main repo README](https://github.com/NirvanaGuha/LinkedInPark) for full documentation.

## Publishing

The CLI is published from the `cli/` folder of the main repo. See `.github/workflows/publish.yml`.

Pre-publish checklist:
1. Bump `cli/package.json` version.
2. Sync `cli/assets/skill/` from the top-level `skill/` (the release workflow handles this).
3. Tag a release in the repo.
