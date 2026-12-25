return {
  "folke/todo-comments.nvim",
  dependencies = { "nvim-lua/plenary.nvim" },
  opts = {
    keywords = {
      FIX = { icon = " ", color = "error", alt = { "FIXME", "BUG", "FIXIT", "ISSUE" } },
      TODO = { icon = " ", color = "info" },
      HACK = { icon = " ", color = "warning", alt = { "WORKAROUND" } },
      WARN = { icon = " ", color = "warning", alt = { "WARNING", "XXX" } },
      PERF = { icon = " ", color = "info", alt = { "OPTIM", "PERFORMANCE", "OPTIMIZE" } },
      NOTE = { icon = " ", color = "hint", alt = { "DOCS" } },
      INFO = { icon = " ", color = "info" },
      TEST = { icon = "⏲ ", color = "test", alt = { "TESTING", "PASSED", "FAILED" } },
      SEC = { icon = "󰒃 ", color = "error", alt = { "SECURITY", "VULN", "AUTH" } },
      REFACTOR = { icon = "󱌣 ", color = "info", alt = { "CLEANUP", "REWORK" } },
      DEPRECATED = { icon = "󰍶 ", color = "warning", alt = { "OBSOLETE", "LEGACY" } },
    },
    colors = {
      error = { "DiagnosticError", "ErrorMsg", "#DC2626" },
      warning = { "DiagnosticWarn", "WarningMsg", "#FBBF24" },
      info = { "DiagnosticInfo", "#2563EB" },
      hint = { "DiagnosticHint", "#10B981" },
      test = { "Identifier", "#A855F7" },
    },
  },
}
