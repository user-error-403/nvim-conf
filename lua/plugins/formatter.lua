return {
  'stevearc/conform.nvim',
  event = { 'BufWritePre' },
  cmd = { 'ConformInfo' },
  keys = {
    {
      '<leader>F',
      function() require('conform').format({ async = true, lsp_format = 'fallback' }) end,
      mode = '',
      desc = 'Format buffer',
    },
  },
  opts = {
    formatters_by_ft = {
      -- Prettier
      javascript = { 'prettier' },
      typescript = { 'prettier' },
      javascriptreact = { 'prettier' },
      typescriptreact = { 'prettier' },
      css = { 'prettier' },
      scss = { 'prettier' },
      html = { 'prettier' },
      json = { 'prettier' },
      jsonc = { 'prettier' },
      yaml = { 'prettier' },
      markdown = { 'prettier_md' },

      -- Shell
      sh = { 'shfmt' },
      bash = { 'shfmt' },
      zsh = { 'shfmt' },

      -- Python
      python = { 'black' },
    },

    -- Fixed formatter args
    formatters = {
      prettier = {
        prepend_args = { '--tab-width', '2' },
      },
      prettier_md = {
        inherit = 'prettier',
        prepend_args = { '--tab-width', '2', '--print-width', '80', '--prose-wrap', 'always' }
      },
      shfmt = {
        prepend_args = { '-i', '2' },
      },
    },

    -- Fallback to LSP formatting
    default_format_opts = {
      lsp_format = 'fallback',
    },

    format_on_save = {
      timeout_ms = 500,
      lsp_format = 'fallback',
    },
  },
}
