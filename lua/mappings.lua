local M = {}
local map = vim.keymap.set 

vim.g.mapleader = ','
vim.g.maplocalleader = ','

-- UNBIND UNUSED FEATURES -------------------------------------------------
map("n", "q", "<Nop>", { desc = "Disable macro recording" })

-- Enable q: q/ and q? keybinds
map("n", "q:", "q:", { desc = "Command-line window" })
map("n", "q/", "q/", { desc = "Forward search history window" })
map("n", "q?", "q?", { desc = "Backward search history window" })

-- quit commandline window
vim.api.nvim_create_autocmd("CmdwinEnter", {
  callback = function()
    map("n", "<Esc>", "<Cmd>quit<CR>", { buffer = true, silent = true })
  end,
})

-- NORMAL MODE: MOVEMENT  ------------------------------------------------
map('n', '<Space>', 'a', { desc = 'Insert after cursor' })
map('n', '<C-Space>', 'i', { desc = 'Insert before cursor' })
map('n', 'i', 'k', { desc = 'Up' })
map('n', 'k', 'j', { desc = 'Down' })
map('n', 'j', 'h', { desc = 'Left' })
map('n', 'f', 'w', { desc = 'Word right' })
map('n', 'a', '^', { desc = 'Line start' })
map('n', 'A', '0', { desc = 'First column of line' })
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
map('n', '<S-Space>', vim.lsp.buf.hover, { desc = 'Hover documentation' })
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
map('x', 'D', '<Esc>"_de', { desc = 'Delete to end of word' })
map('x', '<Space>', '<Esc>i', { desc = 'Insert at cursor' })
map('x', '/', 'y/<C-R>"', { desc = 'Search selected text' })
map('x', '<C-/>', 'gc', { desc = 'Toggle comment selection', remap = true })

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

-- INSERT MODE -----------------------------------------------------------
map('i', '<A-i>', '<Up>', { desc = 'Cursor up' })
map('i', '<A-k>', '<Down>', { desc = 'Cursor down' })
map('i', '<A-j>', '<Left>', { desc = 'Cursor left' })
map('i', '<A-l>', '<Right>', { desc = 'Cursor right' })
map('i', '<A-a>', '<Home>', { desc = 'Line start' })
map('i', '<A-b>', '<C-Left>', { desc = 'Word left' })
map('i', '<A-f>', '<C-Right>', { desc = 'Word right' })
map('i', '<C-BS>', '<C-w>', { desc = 'Delete word left' })
map('i', '<A-BS>', '<C-w>', { desc = 'Delete word left' })
map('i', '<A-d>', '<Del>', { desc = 'Delete forward' })
map('i', '<A-S-d>', '<C-o>dw', { desc = 'Delete word right' })
map('i', '<C-k><C-k>', '<C-o>D', { desc = 'Delete to line end' })
map('i', '<C-p>', '<C-r>+', { desc = 'Paste after cursor' })

-- MULTICURSOR ----------------------------------------------------------
-- Select -> highlight occurence -> stay on first occurence
map('x', '*', 
  function()
    vim.cmd('normal! "zy')
    vim.fn.setreg('/', vim.fn.escape(vim.fn.getreg('z'), '/\\'))
    vim.cmd('set hlsearch')
  end, { desc = 'Highlight selection, stay on it' })
-- Add one cursor and move to the next match. Q toggles, CTRL-L clears all.
map('n', '<C-n>', 'Qn', { desc = 'Add cursor at next match' })


-- NVIM-TREE KEYBINDS ---------------------------------------------------
function M.nvim_tree(bufnr)
  local api = require('nvim-tree.api')
  local opts = { buffer = bufnr, silent = true, nowait = true }

  local function node()
    return api.tree.get_node_under_cursor()
  end

  local function open_file()
    local n = node()
    if not n or n.type ~= 'file' then
      return
    end
    api.node.open.edit(n)
  end

  local function expand_folder()
    local n = node()
    if not n or n.type ~= 'directory' or n.open then
      return
    end
    api.node.open.edit(n)
  end

  local function create_folder()
    local n = node()
    if not n then
      return
    end
    local parent = n.type == 'directory' and n.absolute_path or vim.fs.dirname(n.absolute_path)
    vim.ui.input({ prompt = 'New folder: ' }, function(name)
      if not name or name == '' then
        return
      end
      local path = vim.fs.joinpath(parent, name)
      if vim.fn.mkdir(path, 'p') == 0 then
        vim.notify('Could not create ' .. path, vim.log.levels.ERROR)
        return
      end
      api.tree.reload()
    end)
  end

  map('n', 'i', 'k', vim.tbl_extend('force', opts, { desc = 'Up' }))
  map('n', 'k', 'j', vim.tbl_extend('force', opts, { desc = 'Down' }))
  map('n', 'j', api.node.navigate.parent_close, vim.tbl_extend('force', opts, { desc = 'Collapse folder' }))
  map('n', 'l',  expand_folder, vim.tbl_extend('force', opts, { desc = 'Expand folder' }))
  map('n', '<CR>', open_file, vim.tbl_extend('force', opts, { desc = 'Open file' }))
  map('n', 'a', api.fs.create, vim.tbl_extend('force', opts, { desc = 'Create file' }))
  map('n', 'A', create_folder, vim.tbl_extend('force', opts, { desc = 'Create folder' }))
  map('n', 'd', api.fs.remove, vim.tbl_extend('force', opts, { desc = 'Delete' }))
  map('n', 'x', api.fs.cut, vim.tbl_extend('force', opts, { desc = 'Cut' }))
  map('n', 'P', api.fs.paste, vim.tbl_extend('force', opts, { desc = 'Paste' }))
  map('n', '<Space>', api.marks.toggle, vim.tbl_extend('force', opts, { desc = 'Mark for bulk action' }))
  map('n', '<Esc>', '<C-w>p', vim.tbl_extend('force', opts, { desc = 'Unfocus tree (go to previous window)' })) 
end

return M
