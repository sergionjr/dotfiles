return {
  'neovim/nvim-lspconfig',
  dependencies = {
    'hrsh7th/cmp-nvim-lsp',
  },
  config = function()
    local capabilities = require('cmp_nvim_lsp').default_capabilities()

    vim.api.nvim_create_autocmd('FileType', {
      pattern = { 'go', 'python', 'typescript', 'javascript', 'lua' },
      callback = function()
        local filetype = vim.bo.filetype

        if filetype == 'go' then
          vim.lsp.start {
            name = 'gopls',
            cmd = { 'gopls' },
            root_dir = vim.fs.root(0, { 'go.mod', '.git' }),
            capabilities = capabilities,
          }
        elseif filetype == 'python' then
          vim.lsp.start {
            name = 'pyright',
            cmd = { 'pyright-langserver', '--stdio' },
            root_dir = vim.fs.root(0, { 'pyproject.toml', 'setup.py', '.git' }),
            capabilities = capabilities,
          }
        elseif filetype == 'typescript' or filetype == 'javascript' then
          vim.lsp.start {
            name = 'ts_ls',
            cmd = { 'tsserver', '--stdio' },
            root_dir = vim.fs.root(0, { 'tsconfig.json', 'package.json', '.git' }),
            capabilities = capabilities,
          }
        elseif filetype == 'lua' then
          vim.lsp.start {
            name = 'lua_ls',
            cmd = { 'lua-language-server' },
            root_dir = vim.fs.root(0, { '.luarc.json', '.luacheckrc', '.git' }),
            capabilities = capabilities,
            settings = {
              Lua = {
                runtime = {
                  version = 'LuaJIT',
                },
                workspace = {
                  checkThirdParty = false,
                  library = {
                    vim.env.VIMRUNTIME,
                    '${3rd}/luv/library',
                  },
                },
                completion = {
                  callSnippet = 'Replace',
                },
              },
            },
          }
        end
      end,
    })

    vim.keymap.set('n', 'gd', vim.lsp.buf.definition, {})
    vim.keymap.set('n', 'K', vim.lsp.buf.hover, {})
    vim.keymap.set('n', 'gr', vim.lsp.buf.references, {})
    vim.keymap.set('n', '<leader>ca', vim.lsp.buf.code_action, {})
  end,
}
