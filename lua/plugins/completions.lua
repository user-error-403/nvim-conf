return {
  {
    'saghen/blink.cmp',
    version = '1.*',
    dependencies = { 'rafamadriz/friendly-snippets' },
    opts = {
      -- super-tab: <Tab> accepts the selected item
      keymap = {
        preset = 'super-tab',
        ['<C-k>'] = false,
      },
      cmdline = {
        keymap = {
          ['<Tab>'] = { 'select_and_accept', 'show', 'fallback' },
        },
      },
      signature = {
        enabled = true,
        trigger = {
          show_on_trigger_character = false,
          show_on_insert_on_trigger_character = false,
          show_on_accept_on_trigger_character = false,
        },
      },

      appearance = { nerd_font_variant = 'mono' },

      completion = {
        documentation = { auto_show = false },
      },

      sources = {
        default = { 'lsp', 'path', 'snippets', 'buffer' },
        providers = {
          buffer = {
            score_offset = 100, -- buffer objects first
          },
          lsp = {
            score_offset = 10, -- LSP second (like parameters, types)
          },
          path = {
            score_offset = 0, -- Shouldn't show at all, auto-import disabled
          },
        },
      },
    },
  },
}
