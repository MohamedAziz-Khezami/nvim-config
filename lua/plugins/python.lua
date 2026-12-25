return {
  -- LazyVim's python extra no-ops the mason-nvim-dap python handler, so the
  -- debugpy adapter has to be requested explicitly or `<leader>d*` does nothing.
  {
    "mason-org/mason.nvim",
    opts = { ensure_installed = { "debugpy" } },
  },

  -- venv-selector's macOS defaults look in ~/.conda/envs and /opt/anaconda/bin.
  -- This machine's conda lives in ~/anaconda3, which those patterns never match.
  {
    "linux-cultist/venv-selector.nvim",
    opts = {
      search = {
        anaconda_base = {
          command = "$FD '/python$' ~/anaconda3/bin --no-ignore-vcs --full-path --color never",
          type = "anaconda",
        },
        anaconda_envs = {
          command = "$FD 'bin/python$' ~/anaconda3/envs --no-ignore-vcs --full-path --color never",
          type = "anaconda",
        },
      },
    },
  },

  {
    "neovim/nvim-lspconfig",
    opts = {
      servers = {
        pyright = {
          settings = {
            python = {
              analysis = {
                typeCheckingMode = "standard",
                autoImportCompletions = true,
                diagnosticMode = "openFilesOnly",
                inlayHints = {
                  variableTypes = true,
                  functionReturnTypes = true,
                  callArgumentNames = true,
                },
              },
            },
          },
        },
      },
    },
  },

  -- Format and sort imports with ruff rather than falling back to the LSP.
  {
    "stevearc/conform.nvim",
    opts = {
      formatters_by_ft = {
        python = { "ruff_organize_imports", "ruff_format" },
      },
    },
  },

  {
    "nvim-neotest/neotest",
    optional = true,
    opts = {
      adapters = {
        ["neotest-python"] = {
          runner = "pytest",
          args = { "-vv", "--tb=short" },
        },
      },
    },
  },
}
