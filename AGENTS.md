# AGENTS.md

Guidance for Claude Code and other LLM agents working in this repository.

## Project Overview

- **annertech-ddev-globals**: a DDEV add-on that installs Annertech's **global** commands into `~/.ddev/commands/host`. Nothing goes into the project it is installed from (`project_files: []`).
- Sibling of [annertech-ddev](../annertech-ddev) (per-project add-on). Its `AGENTS.md` holds the shared rules: Rules of Engagement, Commits (`Assisted-by` trailer, single line), 3rd Party Services (Teamwork, no em dash), Communication Style, "Before you say it is done". They apply here unchanged. Do not duplicate them, read them.
- Global commands orchestrate many projects and call the per-project annertech-ddev commands inside each one (`ddev holdmybeer`, `ddev remote-db`). Do not copy per-project logic in here, call it.

## What belongs here

A command belongs here only if it is useful **outside a single project** (works across checkouts, or before a project exists). Everything else goes to annertech-ddev.

## Layout

```
commands/host/   # Installed to ~/.ddev/commands/host
install.yaml     # global_files list, install checks, removal
tests/test.bats  # BATS, installs into a throwaway project
```

## Rules specific to global commands

- Every installed file carries `#ddev-generated` (so updates replace it) and `#annertech-globals` (removal cleanup). Never `#annertech-ddev`: that add-on's removal greps for it.
- Header must include `## CanRunGlobally: true`.
- A global command runs with the **calling** project's `DDEV_*` env. Unset it before touching another project (see `worker()` in `commands/host/sa-response`).
- New command: add it to `global_files`. DDEV itself warns, and skips, when a hand-made copy without `#ddev-generated` is in the way.
- Same name in a project's `.ddev/commands/host` wins over the global one. When moving a command here from annertech-ddev, remove it there too.
- Installing writes to the developer's real `~/.ddev`. Say so before running `ddev add-on get` on this repo.

## Verification

- `bash -n commands/host/*`
- `bats tests/test.bats` (needs Docker and DDEV)
