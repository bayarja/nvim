return {
  "rmagatti/goto-preview",
  event = "LspAttach",
  config = function()
    require("goto-preview").setup({
      width = 100,
      height = 20,
      border = { "↖", "─", "╮", "│", "╯", "─", "╰", "│" },
      default_mappings = false,
      debug = false,
      opacity = nil,
      resizing_mappings = false,
      post_open_hook = nil,
      references = {
        telescope = require("telescope.themes").get_dropdown({ hide_preview = false }),
      },
      focus_on_open = true,
      dismiss_on_move = false,
      force_close = true,
      bufhidden = "wipe",
    })

    local keymap = vim.keymap
    keymap.set("n", "<leader>pd", "<cmd>lua require('goto-preview').goto_preview_definition()<CR>",
      { desc = "Peek definition (popup)" })
    keymap.set("n", "<leader>pt", "<cmd>lua require('goto-preview').goto_preview_type_definition()<CR>",
      { desc = "Peek type definition (popup)" })
    keymap.set("n", "<leader>pi", "<cmd>lua require('goto-preview').goto_preview_implementation()<CR>",
      { desc = "Peek implementation (popup)" })
    keymap.set("n", "<leader>pD", "<cmd>lua require('goto-preview').goto_preview_declaration()<CR>",
      { desc = "Peek declaration (popup)" })
    keymap.set("n", "<leader>pr", "<cmd>lua require('goto-preview').goto_preview_references()<CR>",
      { desc = "Peek references (popup)" })
    keymap.set("n", "<leader>pc", "<cmd>lua require('goto-preview').close_all_win()<CR>",
      { desc = "Close all preview popups" })
  end,
}
