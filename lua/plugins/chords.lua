return {
  "nvim-mini/mini.clue",
  version = "*",
  config = function()
    local miniclue = require("mini.clue")

    -- g chords kept in the popup then hide others
    local keep_g = {
      "g'",
      'g<C-x>',
      'g<Tab>',
      'gD',
      'gd',
      'ge',
      'gg',
      'gi',
      'gr',
      'gT',
      'gt',
    }

    local function g_clues()
      return vim.tbl_filter(function(clue)
        return vim.tbl_contains(keep_g, clue.keys)
      end, miniclue.gen_clues.g())
    end

    miniclue.setup({
      window = {
        delay = 100,
        config = {
          width = 45,
          border = "rounded",
        },
      },
      triggers = {
        { mode = { "n", "x" }, keys = "<Leader>" },
        { mode = { "n", "x" }, keys = "g" },
        { mode = "n",          keys = "<C-w>" },
        { mode = "x",          keys = "w" },
      },
      clues = {
        -- Enhance built-in prefixes with descriptions
        g_clues(),
        miniclue.gen_clues.windows(),
      },
    })

    -- Enable <leader> in pi.nvim buffers
    vim.api.nvim_create_autocmd("FileType", {
      pattern = { "pi-chat-prompt", "pi-chat-history", "pi-chat-attachments" },
      callback = function(args)
        vim.schedule(function()
          if vim.api.nvim_buf_is_valid(args.buf) then
            miniclue.ensure_buf_triggers(args.buf)
          end
        end)
      end,
    })
  end,
}
