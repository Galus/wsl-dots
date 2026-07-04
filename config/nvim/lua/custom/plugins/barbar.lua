-- barbar.nvim: tab-line style buffer bar
-- https://github.com/romgrk/barbar.nvim
--
-- Depends on gitsigns.nvim (already installed by kickstart Section 4) for git
-- status coloring, and on nvim-web-devicons for icons. Kickstart uses
-- mini.icons with a devicons mock, which is activated when
-- `vim.g.have_nerd_font = true`. Without a nerd font, barbar simply renders
-- without icons.

-- Must be set BEFORE the plugin is loaded so barbar skips its own auto-setup.
vim.g.barbar_auto_setup = false

vim.pack.add {
  { src = 'https://github.com/romgrk/barbar.nvim', version = vim.version.range '1.*' },
}

require('barbar').setup {
  -- Anything omitted uses barbar defaults.
  -- See `:help barbar` or https://github.com/romgrk/barbar.nvim#options
  -- animation = true,
  -- insert_at_start = true,
}

-- which-key group so <leader>b* actions show up with descriptions
local ok, wk = pcall(require, 'which-key')
if ok then
  wk.add {
    { '<leader>b', group = '[B]uffer' },
  }
end

-- Keymaps (preserved from the previous config)
local map = function(lhs, rhs, desc) vim.keymap.set('n', lhs, rhs, { desc = desc, silent = true }) end
map('<leader><TAB>', '<Cmd>BufferNext<CR>',           'Next buffer')
map('<leader>k',     '<Cmd>BufferNext<CR>',           'Next buffer')
map('<leader>j',     '<Cmd>BufferPrevious<CR>',       'Previous buffer')
map('<leader>b',     '<Cmd>BufferPick<CR>',           '[B]uffer pick')
map('<leader>d',     '<Cmd>BufferClose<CR>',          'Close buffer')
map('<leader>bb',    '<Cmd>BufferPin<CR>',            '[B]uffer pin')
map('<leader>bp',    '<Cmd>BufferMovePrevious<CR>',   '[B]uffer move previous')
map('<leader>bn',    '<Cmd>BufferMoveNext<CR>',       '[B]uffer move next')
