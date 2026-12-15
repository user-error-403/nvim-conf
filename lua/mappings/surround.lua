-- Wrap the visual selection in a pair: s" s' s` s( s[ s{
local M = {}
local map = vim.keymap.set

local wrappers = {
  ['"'] = { '"', '"' },
  ["'"] = { "'", "'" },
  ['`'] = { '`', '`' },
  ['('] = { '(', ')' },
  [')'] = { '(', ')' },
  ['['] = { '[', ']' },
  [']'] = { '[', ']' },
  ['{'] = { '{', '}' },
  ['}'] = { '{', '}' },
  ['*'] = { '*', '*' },
}

function M.setup()
  map('x', 's', function()
    -- Capture the selection first: after leaving visual mode, getpos() only
    -- sees the '< and '> marks, which lose the shape of block selections.
    local mode = vim.fn.mode():sub(1, 1) -- 'v', 'V' or v-block
    local start, stop = vim.fn.getpos('v'), vim.fn.getpos('.')
    vim.cmd('normal! \27')

    local pair = wrappers[vim.fn.getcharstr()]
    if not pair then
      return
    end

    local left, right = pair[1], pair[2]
    local fl, fc = start[2], start[3]
    local tl, tc = stop[2], stop[3]

    if fl > tl or (fl == tl and fc > tc) then
      fl, fc, tl, tc = tl, tc, fl, fc
    end

    local first_edit = true
    local function insert(row, col, text)
      if not first_edit then
        pcall(function()
          vim.cmd('undojoin') -- keep the wrap a single undo step
        end)
      end
      first_edit = false
      vim.api.nvim_buf_set_text(0, row, col, row, col, { text })
    end

    local cursor_row, cursor_col

    if mode == 'V' then
      local indent = vim.fn.match(vim.fn.getline(fl), '\\S')
      cursor_row, cursor_col = fl, indent < 0 and 0 or indent
      insert(fl - 1, cursor_col, left)
      insert(tl - 1, #vim.fn.getline(tl), right)
    elseif mode == 'v' then
      cursor_row, cursor_col = fl, fc - 1
      insert(tl - 1, tc, right)
      insert(fl - 1, fc - 1, left)
    else -- v-block
      cursor_row, cursor_col = fl, math.min(fc, tc) - 1
      local from, to = math.min(fc, tc) - 1, math.max(fc, tc)
      for l = fl, tl do
        local width = #vim.fn.getline(l)
        if width > from then
          insert(l - 1, math.min(to, width), right)
          insert(l - 1, from, left)
        end
      end
    end

    pcall(
      vim.api.nvim_win_set_cursor,
      0,
      { cursor_row, math.min(cursor_col, #vim.fn.getline(cursor_row)) }
    )
  end, { desc = 'wrap selection' })
end

return M
