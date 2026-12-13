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
opt.winborder = 'rounded'
-- opt.winblend = 5

-- System clipboard used by the y, x and P mappings.
opt.clipboard = 'unnamedplus'

-- Completion. blink.cmp draws its own menu
opt.autocomplete = false
opt.completeopt = { 'menuone', 'noselect', 'popup' }

-- Diagnostics react
opt.updatetime = 250
opt.timeoutlen = 350

-- Hide default UI elements
opt.showmode = false
opt.ruler = false
opt.showcmd = false
