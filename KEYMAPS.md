# Keymap Cheatsheet

Leader key is **`,`** (comma) — not the default `<space>`. Generated from the plugin specs in `lua/bb/plugins/` and `lua/bb/core/keymaps.lua`.

## General

| Key | Mode | Action |
|---|---|---|
| `,nh` | n | Clear search highlight |
| `,+` | n | Increment number under cursor |
| `,-` | n | Decrement number under cursor |
| `,o` | n | Toggle Zen Mode |
| `,rs` | n | Restart LSP |

## Windows & Tabs

| Key | Mode | Action |
|---|---|---|
| `,sv` | n | Split window vertically |
| `,sh` | n | Split window horizontally |
| `,se` | n | Equalize split sizes |
| `,sx` | n | Close current split |
| `,s>` / `,s<` | n | Resize split width +/- |
| `,s+` / `,s-` | n | Resize split height +/- |
| `,to` | n | New tab |
| `,tx` | n | Close tab |
| `,tn` / `,tp` | n | Next / previous tab |
| `,tf` | n | Open current buffer in new tab |
| `<C-h/j/k/l>` | n, t | Navigate split ↔ tmux pane (vim-tmux-navigator) |

## Find / Telescope

| Key | Mode | Action |
|---|---|---|
| `,ff` | n | Find files |
| `,fr` | n | Recent files |
| `,fs` | n | Live grep (find string in cwd) |
| `,fc` | n | Grep string under cursor |
| `,ft` | n | Find todos (Telescope) — defined in both `telescope.lua` and `todo-comments.lua` |
| `,fT` | n | Todos in quickfix list |

## File Explorer (nvim-tree)

| Key | Mode | Action |
|---|---|---|
| `,ee` | n | Toggle file explorer |
| `,ef` | n | Toggle explorer on current file |
| `,ec` | n | Collapse explorer |
| `,er` | n | Refresh explorer |

Inside the tree (buffer-local):

| Key | Action |
|---|---|
| `<CR>` / `o` / double-click | Open |
| `s` | Open: vertical split |
| `i` | Open: horizontal split |
| `<C-t>` | Open: new tab |
| `<Tab>` | Preview |
| `h` | Go to parent dir |
| `<BS>` / `<S-CR>` | Close directory |
| `K` / `J` | First / last sibling |
| `-` | Go up (change root to parent) |
| `<2-RightMouse>` / `<C-]>` | Change root to node (cd) |
| `I` | Toggle gitignore filter |
| `>` | Toggle hidden files |
| `R` | Refresh |
| `ma` / `md` / `mr` | Create / delete / rename |
| `<C-r>` | Rename, omit filename |
| `mx` / `mc` / `mp` | Cut / copy / paste |
| `y` / `Y` / `gy` | Copy name / relative path / absolute path |
| `[c` / `]c` | Prev / next git change |
| `mo` | Run system (open with default app) |
| `q` | Close |
| `?` | Help |

## LSP

| Key | Mode | Action |
|---|---|---|
| `K` | n | Hover doc |
| `gd` | n | Go to definition (Telescope) |
| `gD` | n | Go to declaration (falls back to definition) |
| `gi` | n | Go to implementation (Telescope) |
| `gt` | n | Go to type definition (Telescope) |
| `gR` | n | Show references (Telescope) |
| `,ca` | n, v | Code actions |
| `,rn` | n | Smart rename |
| `,d` | n | Line diagnostics (float) |
| `,D` | n | Buffer diagnostics (Telescope) |
| `[d` / `]d` | n | Prev / next diagnostic (float) |

### Peek / preview popups (goto-preview)

| Key | Mode | Action |
|---|---|---|
| `,pd` | n | Peek definition |
| `,pt` | n | Peek type definition |
| `,pi` | n | Peek implementation |
| `,pD` | n | Peek declaration |
| `,pr` | n | Peek references |
| `,pc` | n | Close all preview popups |

## Completion (insert mode, nvim-cmp)

| Key | Action |
|---|---|
| `<C-j>` / `<C-k>` | Next / previous suggestion |
| `<C-Space>` | Open completion menu |
| `<C-b>` / `<C-f>` | Scroll docs |
| `<C-e>` | Abort |
| `<CR>` | Confirm |

## Todo Comments

| Key | Mode | Action |
|---|---|---|
| `]t` / `[t` | n | Next / previous TODO comment |
| `,ft` | n | Find todos (Telescope) |
| `,fT` | n | Todos in quickfix |

## Git

### gitsigns (buffer-local, on attach)

| Key | Mode | Action |
|---|---|---|
| `]c` / `[c` | n | Next / prev hunk |
| `,hp` | n | Preview hunk |
| `,hs` | n | Stage hunk |
| `,hr` | n | Reset hunk |
| `,hu` | n | Undo stage hunk |
| `,hS` | n | Stage buffer |
| `,hR` | n | Reset buffer |
| `,hd` | n | Diff this |
| `,hb` | n | Blame line |
| `,ht` | n | Toggle deleted |

### Merge / conflicts (diffview + git-conflict)

| Key | Mode | Action |
|---|---|---|
| `,gm` | n | Open merge/diff view |
| `,gM` | n | Close diffview |
| `,gh` | n | File history (current file) |
| `,gH` | n | Repo history |
| `,co` / `,ct` | n | Accept OURS / THEIRS (inside diffview) |
| `co` / `ct` / `cb` / `c0` | n | git-conflict default mappings: choose ours / theirs / both / none |
| `[x` / `]x` | n | git-conflict: prev / next conflict |

## Markdown

| Key | Mode | Action |
|---|---|---|
| `,mr` | n | Toggle render-markdown |
| `,mp` | n | Toggle markdown preview |

## Claude Code (claudecode.nvim)

| Key | Mode | Action |
|---|---|---|
| `,ac` | n | Toggle Claude chat |
| `,aC` | n | Continue last Claude session |
| `,ar` | n | Resume Claude session picker |
| `,ab` | n | Add current buffer to Claude |
| `,as` | v | Send selection to Claude |
| `,af` | n | Focus Claude window |
| `,aa` | n | Accept Claude diff |
| `,ad` | n | Deny Claude diff |

## Discoverability

Press `,` alone and wait — which-key pops up a titled menu of every leader-prefixed mapping, grouped by the next key, so this file only needs to stay roughly in sync rather than exactly.
