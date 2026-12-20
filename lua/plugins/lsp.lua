return {
  {
    'williamboman/mason.nvim',
    opts = {},
  },
  {
    'neovim/nvim-lspconfig',
    dependencies = { 'williamboman/mason.nvim' },
    config = function()
      vim.diagnostic.config({
        virtual_text = { spacing = 2 },
        severity_sort = true,
        float = { border = 'rounded', source = true },
      })

      vim.api.nvim_create_autocmd('LspAttach', {
        callback = function(ev)
          local client = vim.lsp.get_client_by_id(ev.data.client_id)
          if not client then
            return
          end

          -- [ Commented out as ruff somehow able to lints along with ty ]
          --
          -- Prevent ruff in parameter hints, it only lints/format.
          -- if client.name == 'ruff' then
          --   client.server_capabilities.hoverProvider = false
          -- end

          -- [ Commented out as LSP semantics highlighting correctly display now ]
          --
          -- Prevent LSPs to overrides python tree-sitter semantic highlighting
          -- Disabled so LSP semantic tokens can color imported symbols accurately.
          -- Re-enable this block if LSP semantic colors override too much TS highlighting.
          -- if client.name == 'ty' or client.name == 'pyright' or client.name == 'basedpyright' then
          --   client.server_capabilities.semanticTokensProvider = nil
          -- end
        end,
      })

      vim.lsp.config('ty', {
        settings = {
          ty = {
            completions = {
              autoImport = false, -- Disables annoying  auto-import suggestions
            },
          },
        },
      })

      vim.lsp.config('pyright', {
        settings = {
          python = {
            analysis = {
              autoSearchPaths = true,
              useLibraryCodeForTypes = true,
              diagnosticMode = 'openFilesOnly',
            },
          },
        },
      })

      vim.lsp.config('bashls', {
        filetypes = { 'bash', 'sh', 'zsh' },
        settings = {
          bashIde = {
            -- Must be the shellcheck executable path, not a directory.
            shellcheckPath = vim.fn.exepath('shellcheck'),
          },
        },
      })

      vim.lsp.config('lua_ls', {
        settings = {
          Lua = {
            runtime = {
              version = 'LuaJIT',
              path = { 'lua/?.lua', 'lua/?/init.lua' },
            },
            workspace = {
              checkThirdParty = false,
              library = { vim.env.VIMRUNTIME },
            },
            diagnostics = {
              globals = { 'vim', 'Snacks' },
              disable = { 'assign-type-mismatch' }
            },
            telemetry = { enable = false },
          },
        },
      })

      -- Start only servers whose binary is on PATH
      -- suppress error for every python file. e.g. adhock editing doesn't raise
      local start = {}

      -- One type checker: ty first, then pyright, then basedpyright.
      if vim.fn.executable('ty') == 1 then
        table.insert(start, 'ty')
      elseif vim.fn.executable('pyright-langserver') == 1 then
        table.insert(start, 'pyright')
      elseif vim.fn.executable('basedpyright-langserver') == 1 then
        table.insert(start, 'basedpyright')
      end

      if vim.fn.executable('ruff') == 1 then
        table.insert(start, 'ruff')
      end

      if vim.fn.executable('lua-language-server') == 1 then
        table.insert(start, 'lua_ls')
      end

      -- Global LSP from my pixi global
      if vim.fn.executable('bash-language-server') == 1 then
        table.insert(start, 'bashls')
      end

      if vim.fn.executable('markdown-oxide') == 1 then
        table.insert(start, 'markdown_oxide')
      end


      vim.lsp.enable(start)
    end,
  },
}
