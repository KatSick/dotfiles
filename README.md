# macOS dotfiles

## 1. Bootstrap Homebrew and install dependencies

Run the commands from the repository root. If `brew` is already available,
skip the bootstrap step.

```sh
./bootstrap.sh
```

Follow the installer's shell setup instructions so your terminal can find
`brew`. The [bootstrap script](bootstrap.sh) installs Homebrew only.

Review the [Brewfile](Brewfile), then install the listed apps and command-line
tools, including GNU Stow. Run the same commands after adding packages.

```sh
brew bundle install --file=Brewfile
brew bundle check --file=Brewfile
```

Installation can upgrade existing packages. It leaves undeclared packages in
place. **Cleanup only removes packages.** Skip it during setup.

## 2. Sync configs

GNU Stow links individual files from [home/](home/) into your home directory.
Keep the checkout at a stable path such as `~/git/personal/dotfiles`. Moving or deleting it
breaks the links.

Preview the changes from the repository root.

```sh
stow -nv --no-folding -R -t "$HOME" home
```

Review the proposed links. The preview covers configs only. If Stow reports
conflicts, [resolve them](#resolve-conflicts) before continuing.

```sh
stow --no-folding -R -t "$HOME" home
chmod 700 "$HOME/.ssh"
```

Edits through a symlink change the file in the checkout. For example,
`~/.config/tinycast/settings.json` links to [Tinycast settings](home/.config/tinycast/settings.json).
Run `git diff` to review edits before committing.

### Set up Proto MCP for Codex

Keep `~/.codex/config.toml` local. It contains machine-specific paths and trust
decisions. On each new Mac, register Proto once and verify the server.

```sh
codex mcp add proto -- proto mcp
codex mcp get proto
```

## Resolve conflicts

Stow stops when an existing file blocks a link. Compare the two versions
before choosing which to keep. For example, run `diff -u ~/.zshrc home/.zshrc`.

**Keep the repository version.** Move the conflicting local file to a backup
directory, then repeat the sync. This example backs up only `~/.zshrc`.

```sh
backup=$(mktemp -d "$HOME/dotfiles-backup.XXXXXX") &&
	mv "$HOME/.zshrc" "$backup/.zshrc"
```

**Keep local versions.** Stow's `--adopt` moves conflicting regular files
into the checkout, replacing their repository versions. It applies to the
whole package. Save pending changes first and review every proposed move.

```sh
stow -nv --no-folding --adopt -t "$HOME" home
```

If you want all those changes, repeat the command without `-n` by replacing
`-nv` with `-v`. Review `git status --short` and `git diff` afterward.

## Add or remove configs

Mirror the target path under `home/`. Keep private files and runtime data out of
both Git and Stow. Update [.gitignore](.gitignore) and
[home/.stow-local-ignore](home/.stow-local-ignore) separately.

Edit [home/AGENTS.md](home/AGENTS.md) to update the shared instructions for
Claude Code, Codex, and OpenCode. The package links each tool's filename to
this file and skips `~/AGENTS.md`.

After removing an entire directory from `home/`, check the corresponding
paths in `$HOME` for stale links. For example:

```sh
readlink "$HOME/.config/tuicr/config.toml"
```

Resolve relative targets from the directory containing the link. If the link
points to the deleted file in this checkout, remove only that link with
`unlink "$HOME/.config/tuicr/config.toml"`. Leave regular files and unrelated
links alone. Then follow [Sync configs](#2-sync-configs).

Reserve `--compat` for cases where you don't know which paths were removed.
It scans your entire home directory, including caches and worktrees. The
verbose preview can print `Ignoring an absolute symlink` for each unrelated
absolute link it encounters. Those messages alone don't indicate a conflict.

## Optional Homebrew cleanup

Preview which undeclared packages Homebrew would remove.

```sh
brew bundle cleanup --file=Brewfile
```

Only after reviewing the list, add `--force` to apply the removals.
Adding `--zap` can also delete preferences and support files for removed casks.
