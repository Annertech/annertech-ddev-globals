# Contribute to the Annertech-DDEV globals add-on

## How to work on the add-on locally

1. Get this repo locally.
```
git clone git@github.com:Annertech/annertech-ddev-globals.git
```
2. `git switch -c YOUR_FEATURE`
3. Do your changes

## Adding a global command

1. Put it in `commands/host/` (or `commands/web/`), executable.
2. Header: `#ddev-generated`, `#annertech-globals` and `## CanRunGlobally: true`.
3. List it under `global_files` in `install.yaml`.
4. Add it to `README.md` and a check to `tests/test.bats`.

When a command moves here from annertech-ddev, remove it from that add-on in
the same release and add an `rm -f` for the project copy to its
`post_install_actions`, or projects keep a stale per-project copy that wins
over the global one.

## How to test your changes

From inside any DDEV project:
```
ddev add-on get /path/to/annertech-ddev-globals/
```
This writes to your real `~/.ddev`. `bats tests/test.bats` does the same in
a throwaway project.
