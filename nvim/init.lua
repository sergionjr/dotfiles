vim.g.mapleader = ' '
vim.g.maplocalleader = ' '

vim.env.PATH = vim.env.HOME .. '/go/bin:' .. vim.env.PATH

local lazypath = vim.fn.stdpath 'data' .. '/lazy/lazy.nvim'
if not vim.loop.fs_stat(lazypath) then
  vim.fn.system {
    'git',
    'clone',
    '--filter=blob:none',
    'https://github.com/folke/lazy.nvim.git',
    '--branch=stable',
    lazypath,
  }
end
vim.opt.rtp:prepend(lazypath)

require('lazy').setup('plugins')

require 'lsp-settings'
require 'completion'
