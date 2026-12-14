return {
  {
    'nvim-mini/mini.diff',
    version = false,
    event = 'VeryLazy',
    config = function()
      require('mini.diff').setup({
        -- Gutter signs 
        view = {
          style = 'sign',
          signs = { add = '+', change = '~', delete = '󰍴' },
        },
   
        mappings = {
          apply = '<leader>ga',
          reset = '<leader>gr',
          textobject = 'ga',
          goto_first = '[H',
          goto_prev = '[h',
          goto_next = ']h',
          goto_last = ']H',
        },
      })

      vim.keymap.set('n', '<leader>go', '<Cmd>lua MiniDiff.toggle_overlay()<CR>', {
        desc = 'toggle diff overlay',
      })

      -- Prevents hunk operations on normal mode
      for _, key in ipairs({ '<leader>ga', '<leader>gr' }) do
        vim.keymap.set('n', key, function()
          vim.notify('Needs a selection: use visual-block mode', vim.log.levels.WARN)
        end, { desc = 'visual-block mode only' })
      end
    end,
  },
}
