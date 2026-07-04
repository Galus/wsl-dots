-- oil.nvim: buffer-based file manager
-- https://github.com/stevearc/oil.nvim
--
-- Icons come from kickstart's mini.icons devicons mock (active because
-- vim.g.have_nerd_font = true). No need to install nvim-web-devicons.
--
-- The `keymaps = { ['<C-h>'] = false, ['<C-l>'] = false }` entries disable
-- oil's own bindings for those keys inside the oil buffer, letting
-- kickstart's global window-navigation (<C-h>/<C-l> = <C-w>h/l) work
-- inside oil buffers as it does everywhere else.

vim.pack.add { 'https://github.com/stevearc/oil.nvim' }

require('oil').setup {
  columns = { 'icon' },
  keymaps = {
    ['<C-h>'] = false,             -- unmap oil's default (open horizontal split)
    ['<C-l>'] = false,             -- unmap oil's default (refresh)
    ['<M-l>'] = 'actions.refresh', -- replacement for refresh
    ['<M-h>'] = 'actions.select_split',
  },
  view_options = {
    show_hidden = true, -- show dotfiles
  },
}

vim.keymap.set('n', '<leader>-', '<Cmd>Oil<CR>',              { desc = 'Open parent directory (Oil)' })
vim.keymap.set('n', '<leader>e', require('oil').toggle_float, { desc = 'Toggle floating Oil window' })
