-- nvim-highlight-colors: inline color previews for hex, rgb, hsl, css vars, etc.
-- https://github.com/brenoprata10/nvim-highlight-colors
--
-- Note: with `render = 'background'` the virtual_symbol_* options are unused;
-- they only take effect when `render = 'virtual'`. Kept for reference so
-- switching modes is a one-line change.

vim.pack.add { 'https://github.com/brenoprata10/nvim-highlight-colors' }

require('nvim-highlight-colors').setup {
  render = 'background',
  -- render = 'foreground',
  -- render = 'virtual',

  virtual_symbol = '■',
  virtual_symbol_prefix = '',
  virtual_symbol_suffix = '',
  -- 'inline' mimics VS Code style
  -- 'eol'    stands for end of column - pair with `virtual_symbol_suffix = ''`
  -- 'eow'    stands for end of word   - pair with `virtual_symbol_prefix = ' '`
  virtual_symbol_position = 'eow',

  -- Project-specific CSS variable colors (carried over from previous config)
  custom_colors = {
    { label = '%-%-theme%-primary%-color',   color = '#0f1219' },
    { label = '%-%-theme%-secondary%-color', color = '#5a5d64' },
  },

  enable_hex          = true,  -- '#FFFFFF'
  enable_short_hex    = true,  -- '#fff'
  enable_rgb          = true,  -- 'rgb(0 0 0)'
  enable_hsl          = true,  -- 'hsl(150deg 30% 40%)'
  enable_var_usage    = true,  -- 'var(--testing-color)'
  enable_named_colors = true,  -- 'green'
  enable_tailwind     = false, -- 'bg-blue-500'

  exclude_filetypes = {},
  exclude_buftypes  = {},
}

vim.keymap.set('n', '<leader>tc', '<Cmd>HighlightColors Toggle<CR>', { desc = '[T]oggle [C]olors' })
