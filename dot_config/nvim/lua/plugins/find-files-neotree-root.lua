return {
  "folke/snacks.nvim",
  keys = {
    -- Default LazyVim mapping deaktivieren
    { "<leader><space>", false },

    -- Neu: immer im Neo-tree Root suchen
    {
      "<leader><space>",
      function()
        local neotree_root
        do
          local ok, mgr = pcall(require, "neo-tree.sources.manager")
          if ok then
            local state = mgr.get_state("filesystem")
            if state and state.path and state.path ~= "" then
              neotree_root = state.path
            end
          end
        end

        -- Fallback: wenn Neo-tree nicht offen/initialisiert ist
        local cwd = neotree_root or (vim.uv or vim.loop).cwd()

        -- Wichtig: root=false, sonst nimmt LazyVim wieder den Git-Root
        LazyVim.pick("files", { cwd = cwd, root = false })()
      end,
      desc = "Find Files (Neo-tree root)",
    },
  },
}
