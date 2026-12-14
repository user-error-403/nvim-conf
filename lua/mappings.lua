local map = vim.keymap.set

vim.g.mapleader = ','
vim.g.maplocalleader = ','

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
map('n', 'ga', '0', { desc = 'Start of line' })
map('n', 'e', '$', { desc = 'Line end' })
map('n', 'w', '05k', { desc = 'Column 0, up 5 lines' })
map('n', 's', '05j', { desc = 'Column 0, down 5 lines' })
map('n', 'gG', 'G', { desc = 'Buffer end' })
map('n', '<C-/>', 'gcc', { desc = 'Toggle comment line', remap = true })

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
local cr  = vim.api.nvim_replace_termcodes('<CR>',  true, false, true)
local esc = vim.api.nvim_replace_termcodes('<Esc>', true, false, true)

local function insert_line(prefix)
  if vim.bo.buftype ~= '' then
    vim.api.nvim_feedkeys(cr, 'n', false)
  else
    vim.api.nvim_feedkeys(prefix .. cr .. esc, 'n', false)
  end
end

map('n', '<CR>',   function() insert_line('i') end, { desc = 'Split line at cursor' })
map('n', '<C-CR>', function() insert_line('a') end, { desc = 'Split line after cursor' })

-- NORMAL MODE: MATCHES, SEARCH, LSP ----------------------------------------
map('n', 'p', 'N', { desc = 'Previous match' })
map('n', 'gi', 'gri', { desc = 'Goto implementation' })
map('n', 'gy', 'grt', { desc = 'Goto type definition' })
map('n', 'gd', vim.lsp.buf.definition, { desc = 'Goto definition' })
map('n', '<leader><Space>', vim.lsp.buf.hover, { desc = 'Hover documentation' })
map('n', '<leader>d', '<C-w-d>',{ desc = 'Toggle Diagnostics'})
map('n', '<leader>w', vim.diagnostic.setqflist, { desc = 'Workspace Diagnostics' })
map('n', '<leader>x', '<Cmd>cclose<CR> | normal! <Esc><CR>', { desc = 'Close Workspace Diagnostics', silent = true })
map('n', '<Esc>', '<Cmd>nohlsearch<CR>', { desc = 'Clear search highlight', silent = true })

-- NORMAL MODE: SPLITS, BUFFERS, EXPLORER ------------------------------------
-- Focus nvim-tree (open if closed)
map('n', 'ge', function()
  require('nvim-tree.api').tree.focus()
end, { desc = 'Focus nvim-tree' })

map('n', '<C-e>', function()
  local ok = pcall(vim.cmd, 'NvimTreeToggle')
  if not ok then
    vim.notify('NvimTreeToggle is unavailable', vim.log.levels.WARN)
  end
end, { desc = 'Toggle file tree' })

map('n', '<A-q>', ':bp | bd #<CR>', { desc = 'Close buffer cleanly', silent = true })
map('n', '<A-l>', '<Cmd>bnext<CR>', { desc = 'Next buffer' })
map('n', '<A-j>', '<Cmd>bprev<CR>', { desc = 'Previous buffer' })
map('n', '<leader>q', ':bp | bd! #<CR>', { desc = 'Force close buffer', silent = true })
map('n', '<leader>v', '<C-w>v', { desc = 'Vertical split' })
map('n', '<leader>s', '<C-w>s', { desc = 'Horizontal split' })
map('n', '<leader>c', '<C-w>c', { desc = 'Close split' })
map('n', '<leader>l', '<C-w>w', { desc = 'Focus next split' })
map('n', '<leader>j', '<C-w>W', { desc = 'Focus previous split' })
map("n", "<leader>o", "<C-o>", { desc = "Jump back" })
map("n", "<leader>i", "<C-i>", { desc = "Jump forward" })

-- VISUAL MODE --------------------------------------------------------------
map('x', 'i', 'k', { desc = 'Select up' })
map('x', 'k', 'j', { desc = 'Select down' })
map('x', 'j', 'h', { desc = 'Select left' })
map('x', 'f', 'w', { desc = 'Select word right' })
map('x', 'a', '^', { desc = 'Select to line start' })
map('x', 'e', 'g_', { desc = 'Select to line end' })
map('x', 'g', 'gg', { desc = 'Select to buffer start' })
map("x", "<Tab>", ">gv", { desc = "Indent selection" })
map("x", "<S-Tab>", "<gv", { desc = "Unindent selection" })
map('x', 'P', 'p', { desc = 'Paste over selection' })
map('x', 'd', '"_x', { desc = 'Delete character' })
map('x', 'D', '<Esc>"_de', { desc = 'Delete to end of word' })
map('x', '<Space>', '<Esc>i', { desc = 'Insert at cursor' })
map('x', '/', 'y/<C-R>"', { desc = 'Search selected text' })
map('x', '<C-/>', 'gc', { desc = 'Toggle comment selection', remap = true })
map('x', 'wl', 'u', { desc = 'Lowercase section' })
map('x', 'wu', 'U', { desc = 'Uppercase selection' })

-- Enter Visual mode and select in one press.
map('n', 'J', 'vh', { desc = 'Select left' })
map('n', 'I', 'vk', { desc = 'Select up' })
map('n', 'K', 'vj', { desc = 'Select down' })
map('n', 'L', 'vl', { desc = 'Select right' })
map('n', 'B', 'vb', { desc = 'Select word left' })
map('n', 'F', 'vw', { desc = 'Select word right' })
map('n', 'E', 'vg_', { desc = 'Select to line end' })

-- Extend an existing selection with the same keys.
map('x', 'J', 'h', { desc = 'Extend left' })
map('x', 'I', 'k', { desc = 'Extend up' })
map('x', 'K', 'j', { desc = 'Extend down' })
map('x', 'F', 'w', { desc = 'Extend word right' })
map('x', 'E', 'g_', { desc = 'Extend to line end' })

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
map('i', '<C-k><C-k>', '<C-o>d', { desc = 'delete to line end' })
map('i', '<C-p>', '<C-r>+', { desc = 'paste after cursor' })

-- MULTICURSOR ----------------------------------------------------------
-- select -> highlight occurence -> stay on first occurence
map('x', '*', 
  function()
    vim.cmd('normal! "zy')
    vim.fn.setreg('/', vim.fn.escape(vim.fn.getreg('z'), '/\\'))
    vim.cmd('set hlsearch')
  end, { desc = 'highlight selection, stay on it' })

-- add one cursor and move to the next match. q toggles, ctrl-l clears all.
map('n', '<C-n>', 'Qn', { desc = 'add cursor at next match' })


-- UNBIND KEYBINDS -----------------------------------------------------
map("n", "q", "<Nop>", { desc = "Disable macro recording" })

-- Enable q: q/ and q? 
-- explicitly after removing macro record 'q'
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

