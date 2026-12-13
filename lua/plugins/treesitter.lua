return {
  {
    'nvim-treesitter/nvim-treesitter',
    branch = 'main',
    lazy = false,
    build = ':TSUpdate',
    config = function()
      require('nvim-treesitter').setup()

      require('nvim-treesitter').install({
        'python',
        'lua',
        'vim',
        'markdown',
        'bash',
        'json',
        'toml',
        'yaml',
      })

      -- Plugin no longer turns highlighting on.
      -- Starts per buffer and raise if paraser is missing
      vim.api.nvim_create_autocmd('FileType', {
        callback = function(ev)
          local ok = pcall(vim.treesitter.start, ev.buf)
          if ok or vim.bo[ev.buf].buftype ~= '' then
            return
          end
          local ft = vim.bo[ev.buf].filetype
          vim.notify_once(
            ('No treesitter parser for %s. Run :TSInstall %s'):format(ft, ft),
            vim.log.levels.WARN
          )
        end,
      })
    end,
  },
}
