# CLAUDE.md

This file provides guidance to Claude Code (claude.ai/code) when working with code in this repository.

## What this is

A personal Neovim configuration (Lua), plugin-managed by [lazy.nvim](https://github.com/folke/lazy.nvim). There is no application to build — "testing" a change means reloading/starting Neovim and confirming it starts without error and the touched feature behaves.

## Commands

Verify a config change loads without error (headless, no UI, exits on its own):
```sh
nvim --headless -c 'lua vim.schedule(function() vim.cmd("qa") end)'
```

Sync plugins to `lazy-lock.json` (install/update/remove per current specs) after adding, removing, or bumping a plugin:
```sh
nvim --headless "+Lazy! sync" +qa
```

There is no linter/formatter/test suite wired into this repo (no `.stylua.toml`, no CI). `stylua` and `eslint_d` etc. are installed *into Neovim* via `mason-tool-installer` (see `lua/bb/plugins/lsp/mason.lua`) for editing other projects — they don't apply to this repo itself.

## Architecture

**Load order** (`init.lua` → `lua/bb/core/init.lua` → `lua/bb/lazy.lua`):
1. `init.lua` requires `bb.core` (global options/keymaps, loaded eagerly, no plugins involved) then `bb.lazy`.
2. `bb.core.init` requires `bb.core.options` and `bb.core.keymaps`, in that order.
3. `bb.lazy` bootstraps lazy.nvim and imports two directories as plugin specs: `bb.plugins` and `bb.plugins.lsp`.

**Plugin spec convention**: every file under `lua/bb/plugins/` (and `lua/bb/plugins/lsp/`) returns a single lazy.nvim plugin spec table (`return { "author/repo", ... }`). lazy.nvim auto-discovers every file in an imported directory — the filename doesn't need to match the plugin name, but by convention here it does (e.g. `bufferline.lua` → `akinsho/bufferline.nvim`). To add a plugin, add a new file; to remove one, delete the file and run `Lazy sync`.

**Shared UI token**: `lua/bb/core/border.lua` is a pure-data module (no side effects) holding the single source of truth for floating-window border style (`require("bb.core.border").style`). Every plugin that owns a *floating* window (LSP hover/diagnostics in `lspconfig.lua`, `nvim-cmp.lua`, `which-key.lua`, `gitsigns.lua` preview, `dressing.lua`, `telescope.lua`) reads from it instead of hardcoding a border string. When changing the floating-window look, edit this one file — don't reintroduce a hardcoded `border = "..."` in a plugin file. Note: `border`/`title` are `nvim_open_win` *float-only* options — the Snacks/claudecode.nvim terminal is a docked **split** (`claudecode.lua` sets `split_side`), so it silently ignores these keys; don't add them to `snacks.lua`'s `terminal.win`.

**LSP wiring** (`lua/bb/plugins/lsp/`): split across two files.
- `mason.lua` — installs LSP servers (`mason-lspconfig` `ensure_installed`) and formatter/linter binaries (`mason-tool-installer` `ensure_installed`). `conform.nvim` is a listed dependency but its `setup()` call is commented out — format-on-save is *not* currently active despite formatters being installed.
- `lspconfig.lua` — per-server `vim.lsp.config(...)` calls (Neovim 0.11+ / mason-lspconfig v2 pattern: config is declared, then `mason-lspconfig`'s `automatic_enable` calls `vim.lsp.enable()`; the old `handlers = {...}` table style doesn't apply here), diagnostic float/sign config, and the `LspAttach` autocmd that sets all LSP keymaps (most go through Telescope pickers, e.g. `gd` → `Telescope lsp_definitions`, not the raw `vim.lsp.buf.*`).

**Keymap leader is `,` (comma), not the default/common `<space>`** — set in `lua/bb/core/keymaps.lua`. Keep this in mind when adding or reading any `<leader>...` mapping.

**Comments are written in Mongolian (Cyrillic script)** throughout the existing Lua files. Match that when editing nearby code; new standalone files can follow normal project conventions if Mongolian isn't practical.

**Colorscheme**: tokyonight (`colorscheme.lua`), customized via `on_colors` overrides (not the stock palette) — hex values for `bg`, `border`, etc. are redefined there and feed every plugin that reads theme colors (lualine uses its own separate hardcoded palette instead, see `lualine.lua`).
