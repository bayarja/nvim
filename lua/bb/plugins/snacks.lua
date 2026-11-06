return {
  "folke/snacks.nvim",
  priority = 1000,
  lazy = false,
  opts = {
    -- Terminal management (claudecode.nvim ашиглана)
    terminal = {
      win = {
        style = "terminal",
      },
    },
    -- Бусад module-ууд шаардлагатай биш тул унтраасан
    bigfile = { enabled = false },
    dashboard = { enabled = false },
    notifier = { enabled = false },
    quickfile = { enabled = false },
    statuscolumn = { enabled = false },
    words = { enabled = false },
  },
}
