return {
  "christoomey/vim-tmux-navigator",
  cmd = {
    "TmuxNavigateLeft",
    "TmuxNavigateDown",
    "TmuxNavigateUp",
    "TmuxNavigateRight",
  },
  keys = {
    -- iTerm2 дээр Ctrl+H/J/K/L-ыг CSI u escape sequence (`[104;5u` гэх мэт) илгээхээр
    -- тохируулсан үед Neovim 0.10+ эдгээрийг <C-h/j/k/l> гэж танина.
    { "<C-h>", "<cmd>TmuxNavigateLeft<cr>",  desc = "Зүүн цонх руу шилжих" },
    { "<C-j>", "<cmd>TmuxNavigateDown<cr>",  desc = "Доод цонх руу шилжих" },
    { "<C-k>", "<cmd>TmuxNavigateUp<cr>",    desc = "Дээд цонх руу шилжих" },
    { "<C-l>", "<cmd>TmuxNavigateRight<cr>", desc = "Баруун цонх руу шилжих" },
    -- Terminal mode (Claude гэх мэт floating terminal-аас гарах)
    { "<C-h>", "<C-\\><C-n><cmd>TmuxNavigateLeft<cr>",  mode = "t", desc = "Terminal-аас зүүн тийш" },
    { "<C-j>", "<C-\\><C-n><cmd>TmuxNavigateDown<cr>",  mode = "t", desc = "Terminal-аас доош" },
    { "<C-k>", "<C-\\><C-n><cmd>TmuxNavigateUp<cr>",    mode = "t", desc = "Terminal-аас дээш" },
    { "<C-l>", "<C-\\><C-n><cmd>TmuxNavigateRight<cr>", mode = "t", desc = "Terminal-аас баруун тийш" },
  },
}
