-- Theme registry + switcher.
--
--   :Theme                 open a picker with every theme/variant below
--   :Theme kanagawa-wave   switch directly (tab-completes)
--   <leader>uk             same as :Theme
--
-- The last choice is remembered across restarts. To change the default used
-- on a fresh install (or after deleting the state file), edit `M.default`.

local M = {}

M.default = "tokyonight-night"

local state_file = vim.fn.stdpath("state") .. "/theme.txt"

-- Each entry: name shown in the picker, the colorscheme to load, the
-- background, and an optional `setup` run first (for themes whose variants are
-- set through options rather than separate colorscheme names).
M.themes = {
  -- tokyonight
  { name = "tokyonight-night", colorscheme = "tokyonight-night", bg = "dark" },
  { name = "tokyonight-storm", colorscheme = "tokyonight-storm", bg = "dark" },
  { name = "tokyonight-moon", colorscheme = "tokyonight-moon", bg = "dark" },
  { name = "tokyonight-day", colorscheme = "tokyonight-day", bg = "light" },

  -- kanagawa
  { name = "kanagawa-wave", colorscheme = "kanagawa-wave", bg = "dark" },
  { name = "kanagawa-dragon", colorscheme = "kanagawa-dragon", bg = "dark" },
  { name = "kanagawa-lotus", colorscheme = "kanagawa-lotus", bg = "light" },

  -- gruvbox (variants = background x contrast)
  { name = "gruvbox-dark", colorscheme = "gruvbox", bg = "dark", setup = function() require("gruvbox").setup({ contrast = "" }) end },
  { name = "gruvbox-dark-hard", colorscheme = "gruvbox", bg = "dark", setup = function() require("gruvbox").setup({ contrast = "hard" }) end },
  { name = "gruvbox-dark-soft", colorscheme = "gruvbox", bg = "dark", setup = function() require("gruvbox").setup({ contrast = "soft" }) end },
  { name = "gruvbox-light", colorscheme = "gruvbox", bg = "light", setup = function() require("gruvbox").setup({ contrast = "" }) end },
  { name = "gruvbox-light-hard", colorscheme = "gruvbox", bg = "light", setup = function() require("gruvbox").setup({ contrast = "hard" }) end },
  { name = "gruvbox-light-soft", colorscheme = "gruvbox", bg = "light", setup = function() require("gruvbox").setup({ contrast = "soft" }) end },

  -- nightfox
  { name = "nightfox", colorscheme = "nightfox", bg = "dark" },
  { name = "duskfox", colorscheme = "duskfox", bg = "dark" },
  { name = "nordfox", colorscheme = "nordfox", bg = "dark" },
  { name = "terafox", colorscheme = "terafox", bg = "dark" },
  { name = "carbonfox", colorscheme = "carbonfox", bg = "dark" },
  { name = "dayfox", colorscheme = "dayfox", bg = "light" },
  { name = "dawnfox", colorscheme = "dawnfox", bg = "light" },

  -- everforest (variants = background x contrast)
  { name = "everforest-dark", colorscheme = "everforest", bg = "dark", setup = function() require("everforest").setup({ background = "medium" }) end },
  { name = "everforest-dark-hard", colorscheme = "everforest", bg = "dark", setup = function() require("everforest").setup({ background = "hard" }) end },
  { name = "everforest-dark-soft", colorscheme = "everforest", bg = "dark", setup = function() require("everforest").setup({ background = "soft" }) end },
  { name = "everforest-light", colorscheme = "everforest", bg = "light", setup = function() require("everforest").setup({ background = "medium" }) end },
  { name = "everforest-light-hard", colorscheme = "everforest", bg = "light", setup = function() require("everforest").setup({ background = "hard" }) end },
  { name = "everforest-light-soft", colorscheme = "everforest", bg = "light", setup = function() require("everforest").setup({ background = "soft" }) end },

  -- catppuccin
  { name = "catppuccin-mocha", colorscheme = "catppuccin-mocha", bg = "dark" },
  { name = "catppuccin-macchiato", colorscheme = "catppuccin-macchiato", bg = "dark" },
  { name = "catppuccin-frappe", colorscheme = "catppuccin-frappe", bg = "dark" },
  { name = "catppuccin-latte", colorscheme = "catppuccin-latte", bg = "light" },

  -- github
  { name = "github_dark", colorscheme = "github_dark", bg = "dark" },
  { name = "github_dark_default", colorscheme = "github_dark_default", bg = "dark" },
  { name = "github_dark_dimmed", colorscheme = "github_dark_dimmed", bg = "dark" },
  { name = "github_dark_high_contrast", colorscheme = "github_dark_high_contrast", bg = "dark" },
  { name = "github_dark_colorblind", colorscheme = "github_dark_colorblind", bg = "dark" },
  { name = "github_dark_tritanopia", colorscheme = "github_dark_tritanopia", bg = "dark" },
  { name = "github_light", colorscheme = "github_light", bg = "light" },
  { name = "github_light_default", colorscheme = "github_light_default", bg = "light" },
  { name = "github_light_high_contrast", colorscheme = "github_light_high_contrast", bg = "light" },
  { name = "github_light_colorblind", colorscheme = "github_light_colorblind", bg = "light" },
  { name = "github_light_tritanopia", colorscheme = "github_light_tritanopia", bg = "light" },

  -- zed
  { name = "zed-one-dark", colorscheme = "zed-one-dark", bg = "dark" },
  { name = "zed-ayu-mirage", colorscheme = "zed-ayu-mirage", bg = "dark" },
  { name = "zed-macos-classic-dark", colorscheme = "zed-macos-classic-dark", bg = "dark" },
  { name = "zed-graph-paper", colorscheme = "zed-graph-paper", bg = "dark" },
  { name = "zed-oscilloscope", colorscheme = "zed-oscilloscope", bg = "dark" },
  { name = "zed-blueprint", colorscheme = "zed-blueprint", bg = "dark" },

  -- ayu
  { name = "ayu-dark", colorscheme = "ayu-dark", bg = "dark" },
  { name = "ayu-mirage", colorscheme = "ayu-mirage", bg = "dark" },
  { name = "ayu-light", colorscheme = "ayu-light", bg = "light" },
}

local by_name = {}
for _, t in ipairs(M.themes) do
  by_name[t.name] = t
end

local function read_saved()
  local f = io.open(state_file, "r")
  if not f then
    return nil
  end
  local name = vim.trim(f:read("*a") or "")
  f:close()
  return name ~= "" and name or nil
end

local function save(name)
  local f = io.open(state_file, "w")
  if f then
    f:write(name)
    f:close()
  end
end

M.current = nil

--- Apply a theme by registry name. Returns true on success.
function M.apply(name, opts)
  opts = opts or {}
  local t = by_name[name]
  if not t then
    vim.notify("Unknown theme: " .. tostring(name), vim.log.levels.ERROR)
    return false
  end
  vim.o.background = t.bg
  local ok, err = pcall(function()
    if t.setup then
      t.setup()
    end
    vim.cmd.colorscheme(t.colorscheme)
  end)
  if not ok then
    vim.notify(("Failed to load theme %s:\n%s"):format(name, err), vim.log.levels.ERROR)
    return false
  end
  M.current = name
  if opts.save ~= false then
    save(name)
  end
  return true
end

--- Called by LazyVim at startup: last saved theme, else the default.
function M.load()
  local name = read_saved()
  if not (name and by_name[name] and M.apply(name, { save = false })) then
    M.apply(M.default, { save = false })
  end
end

function M.names()
  return vim.tbl_map(function(t)
    return t.name
  end, M.themes)
end

--- Picker over the registry. Moving the cursor doesn't preview; selecting applies.
function M.pick()
  vim.ui.select(M.names(), {
    prompt = "Theme (current: " .. (M.current or "?") .. ")",
  }, function(choice)
    if choice then
      M.apply(choice)
    end
  end)
end

vim.api.nvim_create_user_command("Theme", function(args)
  if args.args == "" then
    M.pick()
  else
    M.apply(args.args)
  end
end, {
  nargs = "?",
  desc = "Switch colorscheme",
  complete = function(lead)
    return vim.tbl_filter(function(n)
      return n:find(lead, 1, true) == 1
    end, M.names())
  end,
})

vim.keymap.set("n", "<leader>uk", M.pick, { desc = "Switch Theme" })

return M
