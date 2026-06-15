return {
  {
    "nvim-treesitter/nvim-treesitter",
    opts = {
      ensure_installed = {
        "hcl",
      },
    },
  },

  -- {
  --   "neovim/nvim-lspconfig",
  --   opts = {
  --     servers = {
  --       svelte = {
  --         cmd = { "svelteserver", "--stdio" },
  --         filetypes = { "svelte" },
  --         root_dir = require("lspconfig.util").root_pattern("package.json", ".git"),
  --       },
  --     },
  --   },
  -- },

  {
    "mason-org/mason.nvim",
    opts = function(_, opts)
      opts.ensure_installed = opts.ensure_installed or {}
      vim.list_extend(opts.ensure_installed, {
        "hclfmt",
      })
    end,
  },

  {
    "stevearc/conform.nvim",
    optional = true,
    opts = {
      formatters_by_ft = {
        hcl = { "hcl" },
      },
    },
  },
}
