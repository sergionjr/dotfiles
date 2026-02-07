-- Load Cursor Dark colorscheme
return {
  'folke/tokyonight.nvim',  -- fallback/base, but we override with cursor-dark
  lazy = false,
  priority = 1000,
  config = function()
    -- Load our custom Cursor Dark theme
    require('cursor-dark').setup()
  end,
}
