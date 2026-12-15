-- nvim-tree buffer-local keys. Wired up as on_attach in plugins/tree.lua.
local M = {}
local map = vim.keymap.set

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
    vim.ui.input({ prompt = 'new folder: ' }, function(name)
      if not name or name == '' then
        return
      end
      local path = vim.fs.joinpath(parent, name)
      if vim.fn.mkdir(path, 'p') == 0 then
        vim.notify('could not create ' .. path, vim.log.levels.ERROR)
        return
      end
      api.tree.reload()
    end)
  end

  map('n', 'i', 'k', vim.tbl_extend('force', opts, { desc = 'up' }))
  map('n', 'k', 'j', vim.tbl_extend('force', opts, { desc = 'down' }))
  map('n', 'j', api.node.navigate.parent_close, vim.tbl_extend('force', opts, { desc = 'collapse folder' }))
  map('n', 'l', expand_folder, vim.tbl_extend('force', opts, { desc = 'expand folder' }))
  map('n', '<cr>', open_file, vim.tbl_extend('force', opts, { desc = 'open file' }))
  map('n', 'a', api.fs.create, vim.tbl_extend('force', opts, { desc = 'create file' }))
  map('n', 'A', create_folder, vim.tbl_extend('force', opts, { desc = 'create folder' }))
  map('n', 'd', api.fs.remove, vim.tbl_extend('force', opts, { desc = 'Delete' }))
  map('n', 'x', api.fs.cut, vim.tbl_extend('force', opts, { desc = 'Cut' }))
  map('n', 'r', api.fs.rename, vim.tbl_extend('force', opts, { desc = 'Rename' }))
  map('n', 'P', api.fs.paste, vim.tbl_extend('force', opts, { desc = 'Paste' }))
  map('n', '<Space>', api.marks.toggle, vim.tbl_extend('force', opts, { desc = 'Mark for bulk action' }))
  map('n', '<Esc>', '<C-w>p', vim.tbl_extend('force', opts, { desc = 'Unfocus tree (go to previous window)' }))
end

return M
