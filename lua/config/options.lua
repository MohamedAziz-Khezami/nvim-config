-- Options are automatically loaded before lazy.nvim startup
-- Default options that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/options.lua

-- LazyVim extra switches. These are read while the extras are being resolved,
-- so they only take effect from this file.
vim.g.lazyvim_python_lsp = "pyright"
vim.g.lazyvim_python_ruff = "ruff"
vim.g.lazyvim_rust_diagnostics = "rust-analyzer"
vim.g.autoformat = false
local opt = vim.opt

opt.scrolloff = 10
opt.sidescrolloff = 10
opt.pumheight = 12

-- Trailing whitespace and hard tabs are silent bugs in Python; make them visible.
opt.list = true
opt.listchars = { tab = "→ ", trail = "·", nbsp = "␣", extends = "›", precedes = "‹" }

opt.splitkeep = "screen"
