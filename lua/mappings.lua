local map = vim.keymap.set

vim.g.mapleader = ','
vim.g.maplocalleader = ','

-- Commandline Tweak ----------------------------------------------------
vim.cmd('command! R restart')
vim.cmd('command! New enew')

-- Moveout of pop-up buffer/terminal/etc --------------------------------
vim.api.nvim_create_autocmd("CmdwinEnter", {
  callback = function()
    map("n", "<Esc>", "<Cmd>quit<CR>", { buffer = true, silent = true })
  end,
})

-- NORMAL MODE: MOVEMENT  ------------------------------------------------
map('n', '<Space>', 'a', { desc = 'Insert after cursor' })
map('n', '<S-Space>', 'i', { desc = 'Insert before cursor' })
map('n', 'i', 'k', { desc = 'Up' })
map('n', 'k', 'j', { desc = 'Down' })
map('n', 'j', 'h', { desc = 'Left' })
map('n', 'f', 'w', { desc = 'Word right' })
map('n', 'a', '^', { desc = 'Line start' })
map('n', 'A', '0', { desc = 'Start of line' })
map('n', 'E', '$', { desc = 'Line end' })
map("n", 'P', '"*P', { desc = "Paste under cursor" })
map('n', 'w', '05k', { desc = 'Column 0, up 5 lines' })
map('n', 's', '05j', { desc = 'Column 0, down 5 lines' })
map('n', 'gG', 'G', { desc = 'Buffer end' })
map("n", "go", "<C-o>", { desc = "Jump back" })
map("n", "gi", "<C-i>", { desc = "Jump forward" })
map('n', '<C-/>', 'gcc', { desc = 'Toggle comment line', remap = true })
map("n", "<Tab>", ">>", { desc = "Indent selection" })
map("n", "<S-Tab>", "<<", { desc = "Unindent selection" })
map("n", "<A-f>", "za", { desc = "Toggle fold" })



-- NORMAL MODE: EDITING ---------------------------------------------------
-- "_ in prevents touching clipboard
map('n', 'x', 'dd', { desc = 'Cut line' })
map('n', 'd', '"_x', { desc = 'Delete character' })
map('n', 'D', '"_de', { desc = 'Delete to end of word' })
map('n', 'c', '"_s', { desc = 'Cut character, insert' })
map('n', 'r', '<C-r>', { desc = 'Redo' })
map('n', '<C-y>', '<C-r>', { desc = 'Redo' })
map('n', '<C-k>', 'DgJ', { desc = 'Delete to line end, join next' })

-- Line split in normal mode
local cr  = vim.api.nvim_replace_termcodes('<CR>', true, false, true)
local esc = vim.api.nvim_replace_termcodes('<Esc>', true, false, true)

local function insert_line(prefix)
  if vim.bo.buftype ~= '' then
    vim.api.nvim_feedkeys(cr, 'n', false)
  else
    vim.api.nvim_feedkeys(prefix .. cr .. esc, 'n', false)
  end
end

map('n', '<CR>', function() insert_line('i') end, { desc = 'Split line at cursor' })
map('n', '<C-CR>', function() insert_line('a') end, { desc = 'Split line after cursor' })

-- NORMAL MODE: MATCHES, SEARCH, LSP ----------------------------------------
map('n', 'p', 'N', { desc = 'Previous match' })
map('n', 'gy', 'grt', { desc = 'Goto type definition' })
map('n', 'gd', vim.lsp.buf.definition, { desc = 'Goto definition' })
map('n', '<leader><Space>', vim.lsp.buf.hover, { desc = 'Hover documentation' })
map('n', '<leader>d', vim.diagnostic.open_float, { desc = 'Toggle Diagnostics' })
map('n', '<Esc>', '<Cmd>nohlsearch<CR>', { desc = 'Clear search highlight', silent = true })
map('n', '<leader>w', function() Snacks.picker.diagnostics() end, { desc = 'Workspace Diagnostics' })


-- Toggle inlay hints
map("n", "gh", function()
  vim.lsp.inlay_hint.enable(not vim.lsp.inlay_hint.is_enabled({ bufnr = 0 }), { bufnr = 0 })
end, { desc = "Inlay hints (LSP)" })

-- NORMAL MODE: SPLITS, BUFFERS, EXPLORER ------------------------------------
-- Focus nvim-tree (open if closed)
map('n', 'ge', function()
  require('nvim-tree.api').tree.focus()
end, { desc = 'Focus nvim-tree' })

map('n', '<C-e>', function()
  local ok = vim.cmd('NvimTreeToggle')
  if not ok then
    vim.notify('NvimTreeToggle is unavailable', vim.log.levels.WARN)
  end
end, { desc = 'Toggle file tree' })

-- Close buffers with conditions
map('n', '<A-q>', function()
  if vim.bo.modified then
    vim.notify(
      "Unsaved Changes! fail to close buffer",
      vim.log.levels.WARN)
    return
  end

  if #vim.fn.getbufinfo({ buflisted = 1 }) > 1 then
    vim.cmd('bp | bd #')
  else
    vim.cmd('bd')
    require('snacks').dashboard({ buf = 0, win = 0 })
  end
end, { desc = 'Close buffer cleanly', silent = true })

map('n', '<A-l>', '<Cmd>bnext<CR>', { desc = 'Next buffer' })
map('n', '<A-j>', '<Cmd>bprev<CR>', { desc = 'Previous buffer' })
map('n', '<leader>q', ':bp | bd! #<CR>', { desc = 'Force close buffer', silent = true })
map('n', '<leader>v', '<C-w>v', { desc = 'Vertical split' })
map('n', '<leader>s', '<C-w>s', { desc = 'Horizontal split' })
map('n', '<leader>c', '<C-w>c', { desc = 'Close split' })
map('n', '<leader>l', '<C-w>l', { desc = 'Focus right split' })
map('n', '<leader>j', '<C-w>h', { desc = 'Focus left split' })

-- VISUAL MODE --------------------------------------------------------------
map('x', 'i', 'k', { desc = 'Select up' })
map('x', 'k', 'j', { desc = 'Select down' })
map('x', 'j', 'h', { desc = 'Select left' })
map('x', 'f', 'w', { desc = 'Select word right' })
map('x', 'a', '^', { desc = 'Select to line start' })
map('x', 'A', '0', { desc = 'Select to start of line' })
map('x', 'E', 'g_', { desc = 'Select to line end' })
map('x', 'g', 'gg', { desc = 'Select to buffer start' })
map("x", "<Tab>", ">gv", { desc = "Indent selection" })
map("x", "<S-Tab>", "<gv", { desc = "Unindent selection" })
map("x", 'P', '"*P', { desc = "Paste over Selection" })
map('x', 'd', '"_x', { desc = 'Delete character' })
map('x', 'D', '<Esc>"_de', { desc = 'Delete to end of word' })
map('x', '<Space>', '<Esc>i', { desc = 'Insert at cursor' })
map('x', '/', 'y/<C-R>"', { desc = 'Search selected text' })
map('x', '<C-/>', 'gc', { desc = 'Toggle comment selection', remap = true })
map('x', 'wl', 'u', { desc = 'Lowercase section' })
map('x', 'wu', 'U', { desc = 'Uppercase selection' })
map('x', "wi'", "i'", { desc = "Select inside ''" })
map('x', 'wi"', 'i"', { desc = 'Select inside ""' })
map('x', "wi`", "i`", { desc = "Select inside ``" })
map('x', "wa'", "a'", { desc = "Select inside ''" })
map('x', 'wa"', 'a"', { desc = 'Select inside ""' })
map('x', "wa`", "a`", { desc = "Select inside ``" })
map("x", "<A-f>", "zf", { desc = "Create fold" })

-- Wrap the selection in a pair (visual mode): lua/mappings/surround.lua
require('mappings.surround').setup()

-- INSERT MODE -----------------------------------------------------------
map('i', '<A-i>', '<up>', { desc = 'cursor up' })
map('i', '<A-k>', '<down>', { desc = 'cursor down' })
map('i', '<A-j>', '<left>', { desc = 'cursor left' })
map('i', '<A-l>', '<right>', { desc = 'cursor right' })
map('i', '<A-a>', '<home>', { desc = 'line start' })
map('i', '<A-b>', '<C-left>', { desc = 'word left' })
map('i', '<A-f>', '<C-right>', { desc = 'word right' })
map('i', '<A-BS>', '<C-w>', { desc = 'delete word left' })
map('i', '<A-d>', '<Del>', { desc = 'delete forward' })
map('i', '<A-S-d>', '<C-o>dw', { desc = 'delete word right' })
map('i', '<C-k>', '<C-o>DgJ', { desc = 'delete to line end' })
map('i', '<C-p>', '<C-r>+', { desc = 'paste after cursor' })

-- MULTICURSOR ----------------------------------------------------------
-- select -> highlight occurence -> stay on first occurence
map('x', '*',
  function()
    vim.cmd('normal! "zy')
    vim.fn.setreg('/', vim.fn.escape(vim.fn.getreg('z'), '/\\'))
    vim.cmd('set hlsearch')
  end, { desc = 'highlight selection, stay on it' })

-- add one cursor and move to the next match. Q toggles, ctrl-l clears all.
map('n', '<C-n>', 'Qn', { desc = 'add cursor at next match' })
map('n', 'Q', 'Q', { desc = 'place/remove multicursor at cursor' })
map('n', 'qm', 'q=', { desc = 'toggle multicursor sync (follow)' })
map('n', 'qa', 'zq*', { desc = "Add cursors to all word occurrences" })

-- UNBIND KEYBINDS -----------------------------------------------------
-- Unbind suspend
map({ "n", "v", "i" }, "<C-z>", "<Nop>", { desc = "Disable Ctrl+Z" })

map("n", "q", "<Nop>", { desc = "Disable macro recording" })

-- Explicitly Enable q: q/ and q?
-- after removing macro record 'q'
map("n", "q:", "q:", { desc = "Command-line window" })
map("n", "q/", "q/", { desc = "Forward search history window" })
map("n", "q?", "q?", { desc = "Backward search history window" })

-- Remove u/U in visual mode already assign to 'w' chords
map("x", "u", "<Nop>", { desc = "Disable built-in lowercase" })
map("x", "U", "<Nop>", { desc = "Disable built-in uppercase" })

-- Unused chords ------ ------------------------------------------------
vim.api.nvim_create_autocmd('VimEnter', {
  once = true,
  callback = function()
    for _, item in ipairs({

      -- remove ununsed 'g' chords
      { 'n', 'gx' },
      { 'x', 'gx' },
      { 'n', 'g%' },
      { 'x', 'g%' },
      { 'o', 'g%' },
      { 'n', 'gO' },

      -- remove 'a' and 'i' chords in visual modes
      { 'x', 'an' },
      { 'x', 'in' },
      { 'x', 'a%' },
    }) do
      pcall(vim.keymap.del, item[1], item[2])
    end
  end,
})
