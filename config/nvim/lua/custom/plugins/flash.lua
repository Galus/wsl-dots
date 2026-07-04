-- flash.nvim: labeled jumps, enhanced f/F/t/T, treesitter-node selection,
-- remote motions, and search integration.
-- https://github.com/folke/flash.nvim
--
-- Replaces the old quick-scope plugin. The enhanced `f`/`F`/`t`/`T` motions
-- cover quick-scope's role (highlighted best targets + repeat with f/;).
-- Additional keymaps below match the README defaults.
--
-- NOTE: `s` and `S` are normally Vim's substitute commands. Flash overrides
-- them for jump / treesitter. Use `cl` / `cc` instead if you miss them.

vim.pack.add { 'https://github.com/folke/flash.nvim' }

require('flash').setup {} -- defaults

local map = function(mode, lhs, fn, desc)
  vim.keymap.set(mode, lhs, fn, { desc = desc })
end

map({ 'n', 'x', 'o' }, 's',     function() require('flash').jump() end,              'Flash')
map({ 'n', 'x', 'o' }, 'S',     function() require('flash').treesitter() end,        'Flash Treesitter')
map('o',               'r',     function() require('flash').remote() end,            'Remote Flash')
map({ 'o', 'x' },      'R',     function() require('flash').treesitter_search() end, 'Treesitter Search')
map('c',               '<C-s>', function() require('flash').toggle() end,            'Toggle Flash Search')
