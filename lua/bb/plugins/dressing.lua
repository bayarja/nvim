return {
  "stevearc/dressing.nvim",
  event = "VeryLazy",
  opts = {
    select = {
      get_config = function(opts)
        if opts.kind == "codeaction" then
          return {
            backend = "nui",
            nui = {
              relative = "cursor",
              max_width = 40,
              border = { style = require("bb.core.border").style },
            },
          }
        end
      end,
    },
  },
}
