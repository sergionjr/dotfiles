return {
  'nvim-treesitter/nvim-treesitter',
  build = ':TSUpdate',
  config = function()
    require('nvim-treesitter').setup({
      ensure_installed = {
        'lua',
        'go',
        'python',
        'typescript',
        'javascript',
        'json',
        'yaml',
        'html',
        'css',
        'bash',
        'markdown',
        'markdown_inline',
      },
      auto_install = true,
    })

    vim.o.foldmethod = 'expr'
    vim.o.foldexpr = 'v:lua.vim.treesitter.foldexpr()'
    vim.o.foldenable = false
  end,
}

