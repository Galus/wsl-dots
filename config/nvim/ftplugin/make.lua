vim.opt_local.tabstop = 4
vim.opt_local.shiftwidth = 4
vim.opt_local.expandtab = false -- Makefiles typically use hard tabs
vim.opt_local.softtabstop = 0 -- disable softtabs
vim.opt_local.makeprg = 'make' -- Set the default make program

vim.keymap.set('n', '<leader>m', ':make<CR>', { buffer = true, desc = 'Run make' })
vim.keymap.set('n', '<leader>mc', ':make clean<CR>', { buffer = true, desc = 'Run make clean' })

-- Removed: `vim.opt_local.filetype = 'makefile'`
-- Neovim detects Makefiles as `filetype=make`, not `makefile`. Setting it to
-- `makefile` at the end of this file (which is itself only loaded when
-- filetype is already `make`) would try to trigger a nonexistent
-- ftplugin/makefile.lua and abandon the settings above.
