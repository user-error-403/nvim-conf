local opt = vim.opt

-- Look and feel
opt.number = true
opt.relativenumber = true
opt.signcolumn = 'yes'
opt.termguicolors = true
opt.laststatus = 3
opt.mouse = 'a'
opt.scrolloff = 4

-- Absolute on insert mode
vim.api.nvim_create_autocmd("InsertEnter", {
  callback = function()
    vim.wo.relativenumber = false
  end,
})

vim.api.nvim_create_autocmd("InsertLeave", {
  callback = function()
    vim.wo.relativenumber = true
  end,
})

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

-- Fix for stupid one-way wayland clipboard
vim.g.clipboard = {
  name = 'wl-clipboard',
  copy = {
    ['+'] = { 'wl-copy' },
    ['*'] = { 'wl-copy' },
  },
  paste = {
    ['+'] = { 'wl-paste', '--no-newline' },
    ['*'] = { 'wl-paste', '--no-newline' },
  },
  cache_enabled = 0,
}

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
-- Suppress undo/redo messages ("N changes; before #...") and oldest/newest change.
opt.shortmess:append('u')

-- Native float message and auto hide cmd line
require('vim._core.ui2').enable({
  msg = {
    targets = { default = 'msg' },
  },
})
opt.cmdheight = 0

-- Match ui2 window background to the message background (editor bg)
vim.api.nvim_create_autocmd('FileType', {
  pattern = { 'cmd', 'msg', 'pager', 'dialog' },
  callback = function(args)
    local normal = vim.api.nvim_get_hl(0, { name = 'Normal' })
    local border = vim.api.nvim_get_hl(0, { name = 'FloatBorder' })
    vim.api.nvim_set_hl(0, 'Ui2Normal', { fg = normal.fg, bg = normal.bg })
    vim.api.nvim_set_hl(0, 'Ui2FloatBorder', { fg = border.fg, bg = normal.bg })

    local hl = { 'Normal:Ui2Normal', 'NormalNC:Ui2Normal', 'FloatBorder:Ui2FloatBorder' }
    if args.match ~= 'pager' then
      table.insert(hl, 'Search:,CurSearch:,IncSearch:')
    end

    vim.api.nvim_set_option_value('winhighlight', table.concat(hl, ','), {
      scope = 'local',
      win = vim.api.nvim_get_current_win(),
    })
  end,
})
