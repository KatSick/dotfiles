# macOS dotfiles

- Use zsh, Homebrew Bundle, and GNU Stow. Start with `git status --short` and `git diff`. Run commands from the checkout that should own the live links.
- Read `Brewfile` before running `brew bundle install --file=Brewfile`. Preview removals separately with `brew bundle cleanup --file=Brewfile`.
- Explore with `ls -la home home/.config`. The Stow package mirrors `$HOME`. Check both `.gitignore` and `home/.stow-local-ignore`. Shared agent instructions live in `home/AGENTS.md`.
- Preview with `stow -nv --no-folding -R -t "$HOME" home`. Apply with `stow --no-folding -R -t "$HOME" home`. Keep `~/.ssh` at mode `700`.
- After deleting whole directories, use `readlink` on the corresponding paths in `$HOME`. Unlink only stale links pointing to deleted files in this checkout. Reserve `--compat` for unknown removed paths: it scans the entire home directory.
- To use repository versions, back up conflicting local files before restowing. To import local files, preview `stow -nv --no-folding --adopt -t "$HOME" home`. Replacing `-nv` with `-v` can overwrite files throughout the package.
- Keep `~/.codex/config.toml` outside Stow. Register Proto with `codex mcp add proto -- proto mcp`.
