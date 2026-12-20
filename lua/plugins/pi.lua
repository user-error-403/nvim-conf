-- mounts my api env and custom pi behavior
local pi_bin = vim.fn.expand("~/.local/bin/pi-nvim")

local profiles = {
  agent = { pi_bin, "--mode", "rpc" },
  qa = { pi_bin, "qa", "--mode", "rpc" },
}
local current_profile = "qa"

return {
  "alex35mil/pi.nvim",
  dependencies = { "HakonHarnes/img-clip.nvim" },

  opts = {
    process = {
      kind = "spawned",
      cmd = vim.deepcopy(profiles[current_profile]),
      -- cmd = { pi_bin, "--approve", "--mode", "rpc" } -> Load per project skills/extensions/settings
    },
    verbs = {
      use_defaults = false,
      pairs = {}
    },

    layout = {
      default = "side",
    },
  },

  config = function(_, opts)
    local pi = require("pi")
    pi.setup(opts)

    local map = vim.keymap.set

    -- Open / resume from anywhere.
    map({ "n", "v" }, "<leader>pp", function() vim.cmd("Pi layout=side") end, { desc = "Pi side panel" })
    map({ "n", "v" }, "<leader>pf", function() vim.cmd("Pi layout=float") end, { desc = "Pi float" })
    map({ "n", "v" }, "<leader>pc", "<Cmd>PiContinue<CR>", { desc = "Pi continue session" })
    map({ "n", "v" }, "<leader>pr", "<Cmd>PiResume<CR>", { desc = "Pi resume session" })
    map({ "n", "v" }, "<leader>pa", "<Cmd>PiAttention<CR>", { desc = "Pi open attention" })
    map("v", "@", "<Cmd>PiSendMention<CR>", { desc = "Pi send mention" })
    map("n", "<leader>pq", "<Cmd>PiStop<CR>", { desc = "Pi stop" })


    local group = vim.api.nvim_create_augroup("pi-keymaps", { clear = true })

    local function buf_map(buf, key, action, modes)
      vim.keymap.set(modes or { "n", "i", "v" }, key, action, { buffer = buf })
    end

    -- Swap Enter and Shift+Enter in the prompt: <CR> inserts a newline and <S-CR> submits
    local pi_submit_cb = {}
    local function swap_enter_keys(buf)
      if not vim.api.nvim_buf_is_valid(buf) or vim.bo[buf].filetype ~= "pi-chat-prompt" then
        return
      end
      if not pi_submit_cb[buf] then
        local m = vim.fn.maparg("<CR>", "i", false, true)
        if type(m) ~= "table" or type(m.callback) ~= "function" then
          return
        end
        pi_submit_cb[buf] = m.callback
      end
      local submit = pi_submit_cb[buf]
      vim.keymap.set("i", "<S-CR>", submit, { buffer = buf, desc = "Submit π prompt" })
      vim.keymap.set("i", "<CR>", "<CR>", { buffer = buf, desc = "New line in π prompt" })
      vim.keymap.set("n", "<S-CR>", submit, { buffer = buf, desc = "Submit π prompt" })
      vim.keymap.set("n", "<CR>", function()
        vim.api.nvim_feedkeys("o", "n", false)
      end, { buffer = buf, desc = "New line in π prompt" })
    end

    -- Shared across all pi panels.
    local function pi_current_layout()
      for _, win in ipairs(vim.api.nvim_list_wins()) do
        local buf = vim.api.nvim_win_get_buf(win)
        if vim.bo[buf].filetype == 'pi-chat-prompt' then
          local cfg = vim.api.nvim_win_get_config(win)
          return (cfg.relative ~= '') and 'float' or 'side'
        end
      end
      return nil
    end

    local function pi_retoggle()
      local layout = pi_current_layout()
      if layout then
        vim.cmd('Pi layout=' .. layout)
      end
    end

    -- Switch pi profile without restarting
    vim.api.nvim_create_user_command("PiProfile", function(o)
      local name = o.args
      if name == "" then
        vim.notify("Pi profile: " .. current_profile, vim.log.levels.INFO)
        return
      end
      local cmd = profiles[name]
      if not cmd then
        vim.notify("Pi profile: unknown profile '" .. name .. "' (agent|qa)", vim.log.levels.WARN)
        return
      end
      current_profile = name
      require("pi.config").options.process.cmd = vim.deepcopy(cmd)
      if pi.connection() ~= nil then
        local layout = pi_current_layout() or "side"
        pi.stop()
        vim.schedule(function()
          pi.show({ layout = layout })
        end)
      else
        vim.notify("Pi profile -> " .. name, vim.log.levels.INFO)
      end
    end, {
      nargs = "?",
      complete = function() return { "agent", "qa" } end,
    })

    vim.api.nvim_create_autocmd("FileType", {
      group = group,
      pattern = { "pi-chat-history", "pi-chat-prompt", "pi-chat-attachments" },
      callback = function(event)
        buf_map(event.buf, "<A-q>", pi_retoggle)
        buf_map(event.buf, "<C-c>", "<Cmd>PiAbort<CR>")
        buf_map(event.buf, "<C-o>", pi.toggle_history_blocks)
      end,
    })

    -- Remove built-in normal keys in chat-history buffer
    local history_redirect_keys = { "i", "I", "a", "A" }
    local function restore_history_keys(buf)
      if not vim.api.nvim_buf_is_valid(buf) then
        return
      end
      for _, key in ipairs(history_redirect_keys) do
        pcall(vim.keymap.del, "n", key, { buffer = buf })
      end
    end

    -- History: jump to prompt.
    vim.api.nvim_create_autocmd("FileType", {
      group = group,
      pattern = "pi-chat-history",
      callback = function(event)
        buf_map(event.buf, "<A-k>", pi.focus_chat_prompt)
        restore_history_keys(event.buf)
        vim.schedule(function() restore_history_keys(event.buf) end)
        vim.api.nvim_create_autocmd({ "WinEnter", "BufEnter" }, {
          group = group,
          buffer = event.buf,
          callback = function() restore_history_keys(event.buf) end,
        })
      end,
    })

    -- Prompt: panel focus, history scrolling, model/thinking, sessions, images.
    vim.api.nvim_create_autocmd("FileType", {
      group = group,
      pattern = "pi-chat-prompt",
      callback = function(event)
        local buf = event.buf


        buf_map(buf, "<A-i>", pi.focus_chat_history)
        buf_map(buf, "<A-k>", pi.focus_chat_attachments)

        buf_map(buf, "<S-Down>", pi.focus_chat_attachments)

        buf_map(buf, "<A-u>", function() pi.scroll_chat_history("up", 2) end)
        buf_map(buf, "<A-o>", function() pi.scroll_chat_history("down", 2) end)

        buf_map(buf, "<M-m>", pi.cycle_model)
        buf_map(buf, "<M-M>", pi.select_model)
        buf_map(buf, "<M-t>", pi.cycle_thinking_level)
        buf_map(buf, "<M-T>", pi.select_thinking_level)

        buf_map(buf, "<M-n>", pi.new_session)
        buf_map(buf, "<M-x>", pi.compact)

        buf_map(buf, "<C-v>", pi.paste_image)

        swap_enter_keys(buf)
        vim.api.nvim_create_autocmd({ "WinEnter", "BufEnter" }, {
          group = group,
          buffer = buf,
          callback = function() swap_enter_keys(buf) end,
        })
      end,
    })

    -- Attachments: jump back to prompt, paste image.
    vim.api.nvim_create_autocmd("FileType", {
      group = group,
      pattern = "pi-chat-attachments",
      callback = function(event)
        buf_map(event.buf, "<A-i>", pi.focus_chat_prompt)
        buf_map(event.buf, "<C-v>", pi.paste_image)
      end,
    })
  end,
}
