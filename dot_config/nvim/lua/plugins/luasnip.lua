return {
  "L3MON4D3/LuaSnip",
  --   lazy = false,
  dependencies = { "rafamadriz/friendly-snippets" },
  config = function()
    require("luasnip.loaders.from_vscode").lazy_load()
    require("luasnip.loaders.from_vscode").lazy_load({
      paths = { "~/.config/nvim/snippets/" },
    })
    -- require("luasnip.loaders.from_lua").load({paths = "~/.config/nvim/LuaSnip/"})
    require("luasnip").config.setup({
      update_events = "TextChanged,TextChangedI",
      enable_autosnippets = true,
    })
  end,
}
