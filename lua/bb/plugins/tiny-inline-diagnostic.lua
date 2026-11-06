return {
  "rachartier/tiny-inline-diagnostic.nvim",
  event = "VeryLazy",
  priority = 1000,
  config = function()
    require("tiny-inline-diagnostic").setup({
      preset = "modern",
      transparent_bg = false,
      hi = {
        error = "DiagnosticError",
        warn = "DiagnosticWarn",
        info = "DiagnosticInfo",
        hint = "DiagnosticHint",
        arrow = "NonText",
        background = "CursorLine",
        mixing_color = "None",
      },
      options = {
        show_source = { enabled = true, if_many = false },
        use_icons_from_diagnostic = false,
        add_messages = true,
        throttle = 20,
        softwrap = 30,
        multilines = {
          enabled = true,
          always_show = false,
          trim_whitespaces = true,
          tabstop = 2,
        },
        show_all_diags_on_cursorline = false,
        enable_on_insert = false,
        enable_on_select = false,
        overflow = { mode = "wrap" },
        break_line = { enabled = false, after = 30 },
        virt_texts = { priority = 2048 },
        severity = {
          vim.diagnostic.severity.ERROR,
          vim.diagnostic.severity.WARN,
          vim.diagnostic.severity.INFO,
          vim.diagnostic.severity.HINT,
        },
        overwrite_events = nil,
      },
    })

    vim.diagnostic.config({ virtual_text = false })
  end,
}
