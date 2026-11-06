return {
  -- VS Code-шиг merge conflict UI (Incoming / Current / Base / Result 4 самбар)
  {
    "sindrets/diffview.nvim",
    dependencies = { "nvim-lua/plenary.nvim" },
    cmd = {
      "DiffviewOpen",
      "DiffviewClose",
      "DiffviewToggleFiles",
      "DiffviewFocusFiles",
      "DiffviewFileHistory",
    },
    keys = {
      { "<leader>gm", "<cmd>DiffviewOpen<cr>",                     desc = "Git: merge/diff view" },
      { "<leader>gM", "<cmd>DiffviewClose<cr>",                    desc = "Git: close diffview" },
      { "<leader>gh", "<cmd>DiffviewFileHistory %<cr>",            desc = "Git: file history (current)" },
      { "<leader>gH", "<cmd>DiffviewFileHistory<cr>",              desc = "Git: repo history" },
    },
    opts = {
      enhanced_diff_hl = true,
      view = {
        merge_tool = {
          layout = "diff3_mixed",   -- 3-way merge layout (OURS | BASE+RESULT | THEIRS)
          disable_diagnostics = true,
        },
      },
      keymaps = {
        view = {
          { "n", "<leader>co", "<cmd>diffget //2<cr>", { desc = "Accept OURS" } },
          { "n", "<leader>ct", "<cmd>diffget //3<cr>", { desc = "Accept THEIRS" } },
        },
      },
    },
  },

  -- Inline conflict marker highlighting + hotkeys
  {
    "akinsho/git-conflict.nvim",
    version = "*",
    event = { "BufReadPre", "BufNewFile" },
    opts = {
      default_mappings = true,       -- co / ct / cb / c0 / [x / ]x
      default_commands = true,
      disable_diagnostics = false,
      list_opener = "copen",
      highlights = {
        incoming = "DiffAdd",
        current  = "DiffText",
      },
    },
  },
}
