return {
  "coder/claudecode.nvim",
  dependencies = { "folke/snacks.nvim" },
  config = function()
    require("claudecode").setup({
      terminal = {
        provider = "snacks", -- terminal window management илүү сайн, input auto-follow тогтвортой
        split_side = "right",
        split_width_percentage = 0.4,
      },
      -- Visual selection-ыг Claude руу илгээх функцийг идэвхжүүлэх
      track_selection = true,
      visual_demotion_delay_ms = 50,
      -- diff-ыг Neovim buffer-д харуулах
      diff_opts = {
        auto_close_on_accept = true,
        show_diff_stats = true,
        vertical_split = true,
        open_in_current_tab = true,
      },
    })

    local keymap = vim.keymap

    -- Chat toggle
    keymap.set("n", "<leader>ac", "<cmd>ClaudeCode<cr>", { desc = "Toggle Claude chat" })
    keymap.set("n", "<leader>aC", "<cmd>ClaudeCode --continue<cr>", { desc = "Continue last Claude session" })
    keymap.set("n", "<leader>ar", "<cmd>ClaudeCode --resume<cr>", { desc = "Resume Claude session picker" })

    -- Context / file mention
    keymap.set("n", "<leader>ab", "<cmd>ClaudeCodeAdd %<cr>", { desc = "Add current buffer to Claude" })
    keymap.set("v", "<leader>as", "<cmd>ClaudeCodeSend<cr>", { desc = "Send selection to Claude" })

    -- Focus terminal
    keymap.set("n", "<leader>af", "<cmd>ClaudeCodeFocus<cr>", { desc = "Focus Claude window" })

    -- Diff review (Claude-ийн санал болгосон өөрчлөлтийг accept/deny)
    keymap.set("n", "<leader>aa", "<cmd>ClaudeCodeDiffAccept<cr>", { desc = "Accept Claude diff" })
    keymap.set("n", "<leader>ad", "<cmd>ClaudeCodeDiffDeny<cr>", { desc = "Deny Claude diff" })
  end,
}
