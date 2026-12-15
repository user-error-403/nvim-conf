return {
  'nvim-lualine/lualine.nvim',
  dependencies = { 'nvim-tree/nvim-web-devicons' },
  event = 'VeryLazy',
  opts = {
    options = {
      theme = {
        normal = {
          a = { bg = '#78A2F8', fg = '#000000', gui = 'bold' },
          b = { bg = '#3e4757', fg = '#FFFFFF' },
          c = { bg = '#20252E', fg = '#FFFFFF' },

        },
        insert = {
          a = { bg = '#37cbd4', fg = '#000000', gui = 'bold' },
          b = { bg = '#3e4757', fg = '#FFFFFF' },
          c = { bg = '#20252E', fg = '#FFFFFF' },
        },
        visual = {
          a = { bg = '#AE90F8', fg = '#000000', gui = 'bold' },
          b = { bg = '#3e4757', fg = '#FFFFFF' },
          c = { bg = '#20252E', fg = '#FFFFFF' },
        },
      },
      globalstatus = true,
      disabled_filetypes = {
        statusline = { 'dashboard', 'alpha', 'ministarter' },
      },
    },
    sections = {
      lualine_a = { 'mode' },
      lualine_b = { 'branch' },
      lualine_c = { { 'diagnostics', symbols = { error = 'E', warn = 'W', info = 'I', hint = 'H' } },
      },
      lualine_x = {
        { 'diff', symbols = { added = '󰐕 ', modified = '~ ', removed = '󰍴 ' } },
      },
      lualine_y = {
        { 'fileformat', separator = ' ',                  padding = { left = 1, right = 0 } },
        { 'location',   padding = { left = 0, right = 1 } },
      },
      lualine_z = {
        {
          'lsp_status',
          icon = '',
          symbols = {
            done = '✓',
            separator = ' ',
          },
        },
      },
    },
    extensions = { 'neo-tree', 'lazy', 'fzf' },
  },
}
