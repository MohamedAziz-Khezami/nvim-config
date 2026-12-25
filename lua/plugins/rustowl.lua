return {
  {
    "cordx56/rustowl",
    version = "*", -- Latest stable version
    build = "cargo install rustowl", -- Or use "cargo binstall rustowl" for faster prebuilt installation
    lazy = false, -- The plugin handles lazy-loading internally for Rust files
    opts = {
      auto_attach = true, -- Automatically attach the RustOwl LSP when opening a Rust file
      auto_enable = true, -- Enable lifetime highlighting immediately (default is false)
      idle_time = 500, -- Hover delay in milliseconds before showing lifetimes
      highlight_style = "undercurl", -- Options: "undercurl" or "underline"
    },
    keys = {
      {
        "<leader>co",
        "<cmd>Rustowl toggle<cr>",
        ft = "rust",
        desc = "Toggle RustOwl Lifetimes",
      },
    },
  },
}

