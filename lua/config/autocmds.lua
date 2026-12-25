-- Autocmds are automatically loaded on the VeryLazy event
-- Default autocmds that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/autocmds.lua

local function augroup(name)
  return vim.api.nvim_create_augroup("mak_" .. name, { clear = true })
end

---Open `cmd` in a split terminal rooted at the project directory.
local function term(cmd)
  return function()
    Snacks.terminal(cmd, {
      cwd = LazyVim.root.get(),
      win = { position = "bottom", height = 0.35 },
    })
  end
end

vim.api.nvim_create_autocmd("FileType", {
  group = augroup("rust_keymaps"),
  pattern = "rust",
  callback = function(ev)
    local function bmap(lhs, rhs, desc)
      vim.keymap.set("n", lhs, rhs, { buffer = ev.buf, desc = desc })
    end

    bmap("<leader>mr", function()
      vim.cmd.RustLsp("runnables")
    end, "Runnables")
    bmap("<leader>mt", function()
      vim.cmd.RustLsp("testables")
    end, "Testables")
    bmap("<leader>mg", function()
      vim.cmd.RustLsp("debuggables")
    end, "Debuggables")
    bmap("<leader>me", function()
      vim.cmd.RustLsp("explainError")
    end, "Explain Error")
    bmap("<leader>mD", function()
      vim.cmd.RustLsp("renderDiagnostic")
    end, "Render Diagnostic")
    bmap("<leader>mm", function()
      vim.cmd.RustLsp("expandMacro")
    end, "Expand Macro")
    bmap("<leader>mp", function()
      vim.cmd.RustLsp("parentModule")
    end, "Parent Module")
    bmap("<leader>md", function()
      vim.cmd.RustLsp("openDocs")
    end, "Open Docs (docs.rs)")
    bmap("<leader>mC", function()
      vim.cmd.RustLsp("openCargo")
    end, "Open Cargo.toml")
    bmap("<leader>mj", function()
      vim.cmd.RustLsp("joinLines")
    end, "Join Lines")

    bmap("<leader>mb", term("cargo build"), "Cargo Build")
    bmap("<leader>mB", term("cargo build --release"), "Cargo Build (release)")
    bmap("<leader>mc", term("cargo clippy --all-targets --all-features"), "Cargo Clippy")
    bmap("<leader>mR", term("cargo run"), "Cargo Run")
    bmap("<leader>mT", term("cargo test"), "Cargo Test (all)")
  end,
})

vim.api.nvim_create_autocmd("FileType", {
  group = augroup("python_keymaps"),
  pattern = "python",
  callback = function(ev)
    local function bmap(lhs, rhs, desc)
      vim.keymap.set("n", lhs, rhs, { buffer = ev.buf, desc = desc })
    end

    -- venv-selector activates the venv in new terminals, so bare `python`
    -- and `pytest` resolve to the selected interpreter.
    bmap("<leader>mr", function()
      term("python " .. vim.fn.shellescape(vim.fn.expand("%:p")))()
    end, "Run File")
    bmap("<leader>mt", function()
      term("pytest " .. vim.fn.shellescape(vim.fn.expand("%:p")) .. " -vv")()
    end, "Pytest File")
    bmap("<leader>mT", term("pytest -vv"), "Pytest (all)")
    bmap("<leader>mm", function()
      term("mypy " .. vim.fn.shellescape(vim.fn.expand("%:p")))()
    end, "Mypy File")
    bmap("<leader>mi", term("ipython"), "IPython REPL")
    bmap("<leader>mv", "<cmd>VenvSelect<cr>", "Select VirtualEnv")
  end,
})

-- Ruff defaults to 88 columns, rustfmt to 100.
vim.api.nvim_create_autocmd("FileType", {
  group = augroup("colorcolumn"),
  pattern = { "python", "rust" },
  callback = function(ev)
    local width = ev.match == "python" and 88 or 100
    vim.opt_local.colorcolumn = tostring(width)
    -- Wrap comments at the same column (formatoptions "c" auto-wraps while typing).
    vim.opt_local.textwidth = width
    vim.opt_local.formatoptions:remove("t") -- don't hard-wrap code, only comments
  end,
})
