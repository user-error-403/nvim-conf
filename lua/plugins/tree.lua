return {
  {
    'nvim-tree/nvim-tree.lua',
    dependencies = { 'nvim-tree/nvim-web-devicons' },
    -- Loaded on first use, so startup stays small.
    cmd = { 'NvimTreeToggle', 'NvimTreeFocus' },
    opts = {
      on_attach = require('mappings').nvim_tree,
      view = { width = 30 },
      git = { enable = true },
      renderer = { 
        group_empty = true ,
        root_folder_label = function(path)
          return vim.fn.fnamemodify(path, ':t'):upper()
        end,
      },
      update_focused_file = { enable = true },
    },
  },
}
