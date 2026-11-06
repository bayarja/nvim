-- Gutter дээр өөрчлөлт харуулах (VS Code / Visual Studio-ийн зүүн зурвас шиг)
return {
  "lewis6991/gitsigns.nvim",
  event = { "BufReadPre", "BufNewFile" },
  opts = {
    signs = {
      add          = { text = "▎" },
      change       = { text = "▎" },
      delete       = { text = "" },
      topdelete    = { text = "" },
      changedelete = { text = "▎" },
      untracked    = { text = "▎" },
    },
    signcolumn = true,
    numhl      = false,
    linehl     = false,
    word_diff  = false,
    current_line_blame = false,
    preview_config = { border = require("bb.core.border").style },
    on_attach = function(bufnr)
      local gs = package.loaded.gitsigns
      local function map(mode, l, r, desc)
        vim.keymap.set(mode, l, r, { buffer = bufnr, desc = desc })
      end

      -- Hunk хооронд үсрэх
      map("n", "]c", function()
        if vim.wo.diff then return "]c" end
        vim.schedule(function() gs.next_hunk() end)
        return "<Ignore>"
      end, "Next hunk")
      map("n", "[c", function()
        if vim.wo.diff then return "[c" end
        vim.schedule(function() gs.prev_hunk() end)
        return "<Ignore>"
      end, "Prev hunk")

      -- Hunk үйлдлүүд
      map("n", "<leader>hp", gs.preview_hunk,       "Preview hunk")
      map("n", "<leader>hs", gs.stage_hunk,         "Stage hunk")
      map("n", "<leader>hr", gs.reset_hunk,         "Reset hunk")
      map("n", "<leader>hu", gs.undo_stage_hunk,    "Undo stage hunk")
      map("n", "<leader>hS", gs.stage_buffer,       "Stage buffer")
      map("n", "<leader>hR", gs.reset_buffer,       "Reset buffer")
      map("n", "<leader>hd", gs.diffthis,           "Diff this")
      map("n", "<leader>hb", function() gs.blame_line({ full = true }) end, "Blame line")
      map("n", "<leader>ht", gs.toggle_deleted,     "Toggle deleted")
    end,
  },
}
