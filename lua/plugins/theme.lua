-- Colorschemes. The active one is chosen by lua/config/theme.lua
-- (:Theme or <leader>uk to switch; the choice is remembered).
-- Every theme is lazy-loaded: lazy.nvim loads it when its colorscheme is used.
return {
  {
    "LazyVim/LazyVim",
    opts = {
      colorscheme = function()
        require("config.theme").load()
      end,
    },
  },
  { "daaanny90/zed.nvim", lazy = true, priority = 1000, opts = { variant = "one-dark", italic_comments = true } },
  { "Shatur/neovim-ayu", name = "ayu", main = "ayu", lazy = true, priority = 1000, opts = {} },
  { "folke/tokyonight.nvim", lazy = true, priority = 1000, opts = { style = "night" } },
  { "rebelot/kanagawa.nvim", lazy = true, priority = 1000, opts = {} },
  { "ellisonleao/gruvbox.nvim", lazy = true, priority = 1000, opts = {} },
  { "EdenEast/nightfox.nvim", lazy = true, priority = 1000, opts = {} },
  { "neanias/everforest-nvim", lazy = true, priority = 1000, main = "everforest", opts = {} },
  { "catppuccin/nvim", name = "catppuccin", lazy = true, priority = 1000 },
  {
    "projekt0n/github-nvim-theme",
    name = "github-theme",
    lazy = true,
    priority = 1000,
    config = function()
      require("github-theme").setup({ options = { transparent = false } })
    end,
  },
}
