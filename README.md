# DDEV Annertech Global Commands

Annertech's **global** DDEV commands: the ones that work across many projects
at once, so they live in `~/.ddev/commands/host` instead of a project's `.ddev`.

Companion to [annertech-ddev](https://github.com/Annertech/annertech-ddev),
which holds the per-project commands. Global commands here call those
per-project commands (`ddev holdmybeer`, `ddev remote-db`, ...) in each
project, so projects still need annertech-ddev installed.

> [!NOTE]
> **This is an Annertech tool!**
> 3rd party developers and agencies are encouraged to take what they need
> and re-use rather than using the add-on directly.

## Installation and Updating

Run once, from inside **any** DDEV project:

```
ddev add-on get annertech/annertech-ddev-globals
```

The commands are copied to `~/.ddev/commands/host` and work from every
project and from outside any project. Nothing is written to the project you
ran it from, so there is nothing to commit. Run the same command again to update.

> [!IMPORTANT]
> DDEV never overwrites a file that lacks the `#ddev-generated` marker. If you
> copied a command into `~/.ddev/commands/host` by hand earlier, delete that
> copy first, the installer warns about it.

Remove with `ddev add-on remove annertech-ddev-globals`.

## Commands

- [`sa-response` - `sar`, `sa-day`](commands/host/sa-response): Security advisory day. Takes the Teamwork cards made on SA day, matches each to a local checkout (by `TEAMWORK_PROJECT_ID` in `.ddev/.env.anner`), assigns them to you and prepares the projects in parallel: Renovate QA when `renovate/drupal-deps` exists on origin, otherwise `holdmybeer`. Live board, markdown summary and desktop notification at the end.

### sa-response setup

- Env: `TEAMWORK_API_KEY`, `TEAMWORK_DOMAIN` (same as annertech-ddev), optionally `SA_RESPONSE_ROOT` (folder holding your checkouts).
- Deps: `jq`, `git`, `curl`, `docker`, `ddev`. Optional: `fzf` (pick between checkouts of the same project), `glab` (Renovate MR link).

```
ddev sa-response --dry-run 111 222      # show the plan only
ddev sa-response -j 4 111 222 333       # 4 projects at a time
ddev sa-response                        # paste card URLs when prompted
```

## Contributing

See [CONTRIBUTE.md](CONTRIBUTE.md).
