return {
  'nvim-lualine/lualine.nvim',
  dependencies = { 'nvim-tree/nvim-web-devicons' },
  event = 'VeryLazy',
  opts = {
    options = {
      theme = {
          normal = {
            a = { bg = '#E8E8E8', fg = '#000000', gui = 'bold' },
            b = { bg = '#20252E', fg = '#FFFFFF' },
            c = { bg = '#20252E', fg = '#FFFFFF' },
          },
          insert = {
            a = { bg = '#37cbd4', fg = '#000000', gui = 'bold' },
            b = { bg = '#20252E', fg = '#FFFFFF' },
            c = { bg = '#20252E', fg = '#FFFFFF' },
          },
          visual = {
            a = { bg = '#f77ced', fg = '#FFFFFF', gui = 'bold' },
            b = { bg = '#20252E', fg = '#FFFFFF' },
            c = { bg = '#20252E', fg = '#FFFFFF' },
          },
          replace = {
            a = { bg = '#E8E8E8', fg = '#000000', gui = 'bold' },
            b = { bg = '#20252E', fg = '#FFFFFF' },
            c = { bg = '#20252E', fg = '#FFFFFF' },
          },
          command = {
            a = { bg = '#b54af7', fg = '#FFFFFF', gui = 'bold' },
            b = { bg = '#20252E', fg = '#FFFFFF' },
            c = { bg = '#20252E', fg = '#FFFFFF' },
          },
          terminal = {
            a = { bg = '#20252E', fg = '#FFFFFF', gui = 'bold' },
            b = { bg = '#20252E', fg = '#FFFFFF' },
            c = { bg = '#20252E', fg = '#FFFFFF' },
          },
          inactive = {
            a = { bg = '#20252E', fg = '#6E7681', gui = 'bold' },
            b = { bg = '#20252E', fg = '#6E7681' },
            c = { bg = '#20252E', fg = '#6E7681' },
          },
        },
        globalstatus = true,
        disabled_filetypes = {
          statusline = { 'dashboard', 'alpha', 'ministarter' },
        },
        globalstatus = true,
        disabled_filetypes = {
          statusline = { 'dashboard', 'alpha', 'ministarter' },
        },
      },
    sections = {
      lualine_a = { 'mode' },
      lualine_b = { 'branch' },
      lualine_c = {
        { 'diagnostics', symbols = { error = 'E', warn = 'W', info = 'I', hint = 'H' } },
        -- { 'filetype', icon_only = true, separator = '', padding = { left = 1, right = 0 } },
        -- { 'filename', path = 1 },
      },
      lualine_x = {
        { 'diff', symbols = { added = '󰐕 ', modified = '󰏫 ', removed = '󰍴 ' } },
        {
        'lsp_status',
        icon = '',
        symbols = {
          done = '✓',
          separator = ' ',
            },
        },
        { 'encoding' },
        { 'fileformat' },
      },
      lualine_y = {
        { 'progress', separator = ' ', padding = { left = 1, right = 0 } },
        { 'location', padding = { left = 0, right = 1 } },
      },
      lualine_z = {
        function() return ' ' .. os.date('%R') end,
      },
    },
    extensions = { 'neo-tree', 'lazy', 'fzf' },
  },
}
