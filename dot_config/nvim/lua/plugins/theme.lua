return {
  {
    "catppuccin/nvim",
    name = "catppuccin",
    lazy = false,
    priority = 1000,
    opts = {
      flavour = "mocha", -- latte, frappe, macchiato, mocha
      transparent_background = true,
      integrations = {
        cmp = true,
        gitsigns = true,
        nvimtree = true,
        treesitter = true,
        notify = true,
        mini = {
          enabled = true,
          indentscope_color = "",
        },
        native_lsp = {
          enabled = true,
          virtual_text = {
            errors = { "italic" },
            hints = { "italic" },
            warnings = { "italic" },
            information = { "italic" },
          },
          underlines = {
            errors = { "underline" },
            hints = { "underline" },
            warnings = { "underline" },
            information = { "underline" },
          },
          inlay_hints = {
            background = true,
          },
        },
      },
    },
    config = function(_, opts)
      require("catppuccin").setup(opts)
      vim.cmd([[colorscheme catppuccin]])
      vim.opt.colorcolumn = { 80, 120 }
      vim.api.nvim_set_hl(0, "ColorColumn", { bg = "#5c5c5c" })
    end,
  },
  {
    "LazyVim/LazyVim",
    opts = {
      -- colorscheme = "bamboo",
      -- colorscheme = "catppuccin",
      -- colorscheme = "everforest",
      -- colorscheme = "flexoki-neovim",
      -- colorscheme = "gruvbox",
      -- colorscheme = "kanagawa",
      -- colorscheme = "matteblack",
      -- colorscheme = "monokai-pro",
      -- colorscheme = "nord",
      -- colorscheme = "rose-pine",
      colorscheme = "tokyonight",
      -- colorscheme = "onedarkpro",
      -- colorscheme = "solarized",
    },
  },
}
