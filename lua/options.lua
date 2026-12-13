local opt = vim.opt

-- Look and feel
opt.number = true
opt.relativenumber = true
opt.signcolumn = 'yes'
opt.termguicolors = true
opt.laststatus = 3
opt.mouse = 'a'
opt.scrolloff = 4

-- Editing
opt.expandtab = true
opt.shiftwidth = 4
opt.tabstop = 4
opt.softtabstop = 4
opt.smartindent = true
opt.undofile = true

-- Search
opt.hlsearch = true
opt.incsearch = true
opt.ignorecase = true
opt.smartcase = true

-- Windows
opt.splitright = true
opt.splitbelow = true

-- Indent guides 
-- opt.list = true
-- opt.listchars = { leadmultispace = '│   ' }

-- System clipboard used by the y, x and P mappings.
opt.clipboard = 'unnamedplus'

-- Completion LSP server source
opt.autocomplete = true
opt.completeopt = { 'menuone', 'noselect', 'popup' }

-- Diagnostics react
opt.updatetime = 250
opt.timeoutlen = 350
