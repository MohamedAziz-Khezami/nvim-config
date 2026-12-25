  return {
    "esmuellert/codediff.nvim",
    cmd = "CodeDiff",
    keys = {
      { "<leader>gd", "<cmd>CodeDiff<cr>", desc =
  "CodeDiff: working tree" },
    },
    opts = {
      diff = { layout = "side-by-side" }, -- or "inline"
    },
  }
