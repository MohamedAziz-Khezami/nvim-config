-- Keymaps are automatically loaded on the VeryLazy event
-- Default keymaps that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/keymaps.lua

local map = vim.keymap.set

-- Keep the cursor centred when jumping, so context stays on screen.
map("n", "n", "nzzzv", { desc = "Next Search Result" })
map("n", "N", "Nzzzv", { desc = "Prev Search Result" })
map("n", "<C-d>", "<C-d>zz", { desc = "Half Page Down" })
map("n", "<C-u>", "<C-u>zz", { desc = "Half Page Up" })
map("n", "J", "mzJ`z", { desc = "Join Line" })

-- Shifting a selection normally drops it; keep it for repeated indents.
map("x", "<", "<gv", { desc = "Indent Left" })
map("x", ">", ">gv", { desc = "Indent Right" })

-- Pasting over a selection normally overwrites the unnamed register with the
-- text you just replaced, so a second paste yanks the wrong thing.
map("x", "p", [["_dP]], { desc = "Paste Over Selection" })

-- Single-char deletes shouldn't clobber the yank register.
map("n", "x", [["_x]], { desc = "Delete Char" })

-- Move by visual line when a long line is soft-wrapped.
map({ "n", "x" }, "<Down>", "v:count == 0 ? 'gj' : '<Down>'", { expr = true, silent = true })
map({ "n", "x" }, "<Up>", "v:count == 0 ? 'gk' : '<Up>'", { expr = true, silent = true })

-- `<leader>m` is the build/run group. LazyVim's refactoring extra owns
-- `<leader>r`, so that prefix is not available. The entries themselves are
-- buffer-local and defined per language in config/autocmds.lua.
LazyVim.on_load("which-key.nvim", function()
  require("which-key").add({ { "<leader>m", group = "make/run", icon = "" } })
end)
