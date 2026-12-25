return {
  -- rustaceanvim owns the rust-analyzer client, so this entry exists only to
  -- attach keys to it through LazyVim's LSP keymap mechanism; it is not a server.
  -- Hover actions are a superset of plain hover: docs plus jump-to-impl and runnables.
  {
    "neovim/nvim-lspconfig",
    opts = {
      servers = {
        ["rust-analyzer"] = {
          enabled = false,
          keys = {
            {
              "K",
              function()
                vim.cmd.RustLsp({ "hover", "actions" })
              end,
              desc = "Hover Actions",
            },
          },
        },
      },
    },
  },

  {
    "mrcjkb/rustaceanvim",
    opts = {
      server = {
        default_settings = {
          ["rust-analyzer"] = {
            -- LazyVim turns checkOnSave on but leaves the command at `cargo check`,
            -- which skips every clippy lint.
            check = {
              command = "clippy",
              extraArgs = { "--no-deps" },
            },
            inlayHints = {
              closureReturnTypeHints = { enable = "with_block" },
              parameterHints = { enable = true },
              lifetimeElisionHints = { enable = "always", useParameterNames = true },
              -- Make implicit ownership mechanics visible while learning:
              -- `ref`/`ref mut` in patterns, auto-deref/auto-borrow, and drop points.
              bindingModeHints = { enable = true },
              expressionAdjustmentHints = { enable = "always" },
              implicitDrops = { enable = true },
            },
            completion = {
              callable = { snippets = "fill_arguments" },
            },
            imports = {
              granularity = { group = "module" },
              prefix = "self",
            },
          },
        },
      },
    },
  },
}
