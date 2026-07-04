-- bullets.vim: auto-continue bullet/numbered lists
-- https://github.com/bullets-vim/bullets.vim
--
-- Pure vimscript plugin. Activates itself on markdown, text, gitcommit, and
-- scratch by default. No setup() call needed; no options were set in the
-- previous config either.
--
-- If you ever want to customize:
--   vim.g.bullets_enabled_file_types = { 'markdown', 'text', 'gitcommit', 'scratch' }
--   vim.g.bullets_set_mappings        = 1
--   vim.g.bullets_checkbox_markers    = ' .oOX'
-- See :help bullets or the plugin README for the full list.

vim.pack.add {
  'https://github.com/bullets-vim/bullets.vim',
}
