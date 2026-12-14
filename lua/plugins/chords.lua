return {
  "nvim-mini/mini.clue",
  version = "*",
  config = function()
    local miniclue = require("mini.clue")
    miniclue.setup({
      window = {
        delay = 200,
        config = {
          width = 45,
          border = "rounded",
        },
      },
      triggers = {
        { mode = { "n", "x" }, keys = "<Leader>" },
        { mode = { "n", "x" }, keys = "g" },
        { mode = "n", keys = "<C-w>" },
      },
      clues = {
        -- Enhance built-in prefixes with descriptions
        miniclue.gen_clues.g(),
        miniclue.gen_clues.windows(),
      },
    })
  end,
}

