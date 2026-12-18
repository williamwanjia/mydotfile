# AGENTS.md

Personal dotfiles for a Linux workstation (Ubuntu x86_64, plus Raspberry Pi
scripts). No build system, no tests, no CI — every file is a config for a tool
on the user's machine.

## Setup

- `setup.sh` is the primary installer (x86_64 Ubuntu). It installs system
  tools and symlinks repo configs into `~` / `~/.config` via `safe_link`,
  which backs up any pre-existing file as `.bak`.
- Steps are idempotent: completed markers are logged to
  `~/.sys_install_log.sh`. To re-run a step, remove its line from that log
  first.
- `setup_arm.sh` (SBC/RPi) is currently broken: it calls `log_done` /
  `already_done`, which are never defined in that file, so it aborts in the
  first function. It also downloads the x86_64 lazygit tarball for an ARM
  machine. Port the helpers from `setup.sh` before running it.

## Live vs. stale configs

Only what `setup.sh` symlinks is actually in use: root `zshrc` → `~/.zshrc`,
`gitconfig`, `tmux.conf`, `starship.toml`, and the `nvim/`, `kitty/`,
`superfile/`, `qtile/` directories.

Do not assume anything else is active:

- `zsh/.zshrc` is a stale copy (references an old `jiawan` home). The root
  `zshrc` is the live one and hardcodes `jia.wan`-specific paths (ROS jazzy,
  project dirs, opencode).
- `bashrc_U18`, `vim/`, `i3wm/`, `keyd/`, `kmonad/`, `ssh/`, `terminator/`,
  `autorandr/` are not installed by `setup.sh`.
- nvim is the primary editor; `vim/` is legacy (see `README.md`).

## nvim

- LazyVim-based: `nvim/init.lua` bootstraps lazy.nvim. Shared config lives in
  `nvim/lua/config/*.lua`; plugin specs are one file per plugin area in
  `nvim/lua/plugins/*.lua`.
- Plugin versions are pinned in `nvim/lazy-lock.json`. Do not hand-edit it;
  regenerate with `:Lazy sync`.
- Format Lua with stylua per `nvim/stylua.toml` (2-space indent, 120 columns).

## Docs

- `README.md` is stale (only covers the legacy vim setup). Trust `setup.sh`
  over prose.
