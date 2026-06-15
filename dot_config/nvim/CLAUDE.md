# CLAUDE.md

This file provides guidance to Claude Code (claude.ai/code) when working with code in this repository.

## Overview

This is a LazyVim-based Neovim configuration. LazyVim is a Neovim setup powered by lazy.nvim with sane default settings for options, autocmds, and keymaps. It's highly extensible through a plugin-based architecture.

## Architecture

### Entry Point
- `init.lua`: Single-line bootstrap that requires the main config
- `lua/config/lazy.lua`: Bootstraps lazy.nvim plugin manager and loads all plugin specs

### Configuration Structure

The configuration follows LazyVim's standard directory layout:

- **`lua/config/`**: Core configuration
  - `lazy.lua`: Plugin manager setup and specification loading
  - `options.lua`: Vim options (overrides/extends LazyVim defaults)
  - `keymaps.lua`: Custom keymaps (extends LazyVim defaults)
  - `autocmds.lua`: Custom autocommands (extends LazyVim defaults)

- **`lua/plugins/`**: Plugin specifications
  - Each `.lua` file returns a table/list of plugin specs
  - All files are automatically loaded by lazy.nvim
  - Plugins can override, extend, or disable LazyVim's default plugins
  - `example.lua`: Disabled example file showing various plugin configuration patterns

- **`plugin/after/`**: Post-load plugin files
  - `transparency.lua`: Sets transparent background for various UI elements

### Plugin System

Plugins are managed by [lazy.nvim](https://github.com/folke/lazy.nvim). The system works as follows:

1. lazy.nvim auto-installs itself on first run
2. Loads LazyVim core plugins via `{ import = "lazyvim.plugins" }`
3. Loads custom plugins via `{ import = "plugins" }` (all files in `lua/plugins/`)
4. Custom plugins can override LazyVim defaults by matching the plugin name

### Theme System

This configuration has a custom theme hot-reload system:

- **`lua/plugins/all-themes.lua`**: Declares 11+ theme plugins (bamboo, catppuccin, everforest, flexoki, gruvbox, kanagawa, matteblack, monokai-pro, nord, rose-pine, tokyonight)
- **`lua/plugins/omarchy-theme-hotreload.lua`**: Implements hot-reloading for themes
  - Listens for `User LazyReload` autocmd
  - Reads `lua/plugins/theme.lua` to determine active theme
  - Unloads and reloads theme modules for instant switching
  - Re-applies transparency settings after theme change
- **`lua/plugins/theme.lua`**: NOT checked into repo - this file should be created/edited to switch themes
  - Should return a spec like: `{ { "LazyVim/LazyVim", opts = { colorscheme = "gruvbox" } } }`
- **`plugin/after/transparency.lua`**: Applied after colorscheme loads to make backgrounds transparent

To switch themes: Edit `lua/plugins/theme.lua` to set the desired colorscheme, then run `:Lazy reload` in Neovim.

### LazyVim Extras

The config uses LazyVim extras (pre-configured plugin bundles):
- `lazyvim.plugins.extras.editor.neo-tree`: File explorer (tracked in `lazyvim.json`)

## Development Workflow

### Testing Configuration Changes

After modifying config files:
1. Restart Neovim, OR
2. Use `:Lazy reload` to reload plugins without restart
3. For theme changes specifically, the hot-reload system automatically handles updates on `:Lazy reload`

### Adding New Plugins

Create a new file in `lua/plugins/` returning a plugin spec table:

```lua
return {
  {
    "author/plugin-name",
    lazy = false,  -- or true to lazy-load
    opts = { },    -- plugin options
  }
}
```

### Extending LazyVim Defaults

To extend (not replace) LazyVim's default plugin configurations, use an opts function:

```lua
return {
  {
    "nvim-treesitter/nvim-treesitter",
    opts = function(_, opts)
      vim.list_extend(opts.ensure_installed, { "new_language" })
    end,
  }
}
```

### Overriding vs Extending

- **Overriding**: Setting `opts = { }` replaces LazyVim's options
- **Extending**: Using `opts = function(_, opts)` merges with LazyVim's options
- **Disabling**: Setting `enabled = false` disables a LazyVim plugin

## Important Configuration Details

### Plugin Loading
- Custom plugins are **not** lazy-loaded by default (`lazy = false` in config)
- LazyVim's own plugins are lazy-loaded by default
- Set `lazy = true` on custom plugins to defer loading

### Configuration Precedence
1. LazyVim base configuration
2. LazyVim extras (from `lazyvim.json`)
3. Custom configs in `lua/config/`
4. Custom plugins in `lua/plugins/`
5. After files in `plugin/after/`

### Current Customizations
- Relative line numbers disabled (`vim.opt.relativenumber = false` in options.lua)
- Neo-tree file explorer enabled
- Transparent background applied to all UI elements
- Theme hot-reload system enabled
