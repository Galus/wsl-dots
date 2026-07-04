-- fortune.nvim: random quotes / fortunes for dashboard footers
-- https://github.com/rubiin/fortune.nvim
--
-- Pure lua helper library. Does nothing visible on its own; expose the quote
-- via `require('fortune').get_fortune()` from a dashboard plugin (e.g.
-- mini.starter, alpha-nvim). Wiring into mini.starter happens in
-- ministarter.lua.
--
-- If you ever want to customize, call setup here, e.g.:
--   require('fortune').setup { max_width = 60 }

vim.pack.add { 'https://github.com/rubiin/fortune.nvim' }
