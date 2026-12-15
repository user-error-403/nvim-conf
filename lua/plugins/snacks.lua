return {
  'folke/snacks.nvim',
  lazy = false,
  keys = {
    { '<leader>ff', function() Snacks.picker.files() end,       desc = 'Find files' },
    { '<leader>fg', function() Snacks.picker.grep() end,        desc = 'Live grep' },
    { '<leader>fw', function() Snacks.picker.grep_word() end,   mode = { 'n', 'x' },        desc = 'Grep word under cursor' },
    { '<leader>fb', function() Snacks.picker.buffers() end,     desc = 'Buffers' },
    { '<leader>fh', function() Snacks.picker.help() end,        desc = 'Help tags' },
    { '<leader>fo', function() Snacks.picker.recent() end,      desc = 'Recent files' },
    { '<leader>fd', function() Snacks.picker.diagnostics() end, desc = 'Diagnostics' },
    { '<leader>fr', function() Snacks.picker.resume() end,      desc = 'Resume last search' },
  },
  opts = {
    indent = {
      enabled = true,
      char = '│',
    },
    dashboard = {
      enabled = true
    },
    picker = {
      enabled = true,
      layout = {
        layout = {
          -- Override the backdrop (black bg)
          backdrop = { bg = '#2E3440' },
        },
      },
      sources = {
        files = {
          cmd = 'rg',
          hidden = true,
          exclude = { '.git', 'node_modules', '.cache', '.npm', 'Music', '.venv', '__pycache__' },
          finder = function(opts, ctx)
            return require('snacks.picker.source.files').files(
              vim.tbl_extend('force', opts, { live = true }),
              ctx
            )
          end,
        },
        grep = {
          exclude = { '.git', 'node_modules', '.cache', '.npm', 'Music', '.venv', '__pycache__' },
        },
      },
      win = {
        input = {
          keys = {
            i = 'list_up',
            k = 'list_down',
            j = function() vim.cmd('normal! h') end,
            h = function() end,
          },
        },
        list = {
          keys = {
            i = 'list_up',
            k = 'list_down',
          },
        },
      },
    },
  },
}
