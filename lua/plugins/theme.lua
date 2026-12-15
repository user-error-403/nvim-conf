return {
  {
    'Mofiqul/vscode.nvim',
    lazy = false,
    priority = 1000,
    opts = {
      style = 'dark',
      transparent = false,
      italic_comments = true,
      -- Override nvim tree background
      disable_nvimtree_bg = true,
      -- Custom color override
      color_overrides = {
        d_black_10 = '#2E3440', -- editor background
        d_gray_170 = '#CCCCCC', -- default text
        d_gray_70 = '#6E7681',  -- line numbers, fold column
      },
      group_overrides = {
        NormalNC                        = { bg = '#2E3440' },
        NormalFloat                     = { fg = '#CCCCCC', bg = '#20252E' },
        BlinkCmpMenu                    = { fg = '#CCCCCC', bg = '#20252E' },
        FloatBorder                     = { fg = '#454545', bg = '#20252E' },
        PmenuSel                        = { fg = '#FFFFFF', bg = '#2489DB' },
        Comment                         = { fg = '#9E9E9E', italic = true },
        SpecialComment                  = { fg = '#9E9E9E', italic = true },
        -- Treesitter
        ['@comment']                    = { fg = '#9E9E9E', italic = true },
        ['@comment.documentation']      = { fg = '#9E9E9E', italic = true },
        ['@variable']                   = { fg = '#9CDCFE' },
        ['@variable.member']            = { fg = '#9CDCFE' },
        ['@property']                   = { fg = '#9CDCFE' },
        ['@variable.parameter']         = { fg = '#9CDCFE' },
        -- Builtin Python types (list, dict, int, str, etc)
        ['@type.builtin']               = { fg = '#4EC9B0' },
        -- Indent guides
        Whitespace                      = { fg = '#525252' },
        -- LSP
        ['@lsp.type.variable']          = { fg = '#9CDCFE' },
        ['@lsp.type.property']          = { fg = '#9CDCFE' },
        ['@lsp.type.parameter']         = { fg = '#9CDCFE' },

        -- Delimiters
        ['@punctuation.bracket.round']  = { fg = '#3299ed' },
        ['@punctuation.bracket.square'] = { fg = '#edc06d' },
        ['@punctuation.bracket.curly']  = { fg = '#C678DD' },


        -- Theme adds a bg band to expanded folders; keep names plain like collapsed ones.
        NvimTreeOpenedFolderName = { fg = '#CCCCCC', bg = 'NONE' },
        -- Keep the tree's empty area seamless with the editor.
        NvimTreeEndOfBuffer = { fg = '#2E3440', bg = '#2E3440' },

        -- Git diff colors in one place. lualine's diff  and the mini.diff gutter signs
        LuaLineDiffAdd = { fg = '#2fc427' },
        LuaLineDiffChange = { fg = '#e8e8a9' },
        LuaLineDiffDelete = { fg = '#fc4e80' },

        MiniDiffSignAdd = { link = 'LuaLineDiffAdd' },
        MiniDiffSignChange = { link = 'LuaLineDiffChange' },
        MiniDiffSignDelete = { link = 'LuaLineDiffDelete' },

        -- Editor focus = tree is "not current" -> NC group used.
        -- Set,so the window doesn't fall back to the black terminal background.
        NvimTreeNormalNC = { bg = '#2E3440' },
        NvimTreeWinSeparator = { fg = '#454545', bg = '#2E3440' },
        -- Current focus in the tree
        NvimTreeCursorLine = { bg = '#20252E' },
      },
    },
    config = function(_, opts)
      require('vscode').setup(opts)
      vim.cmd.colorscheme('vscode')
    end,
  },
}
