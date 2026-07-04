-- vim-tmux-navigator: seamless <C-h/j/k/l> between nvim splits and tmux panes
-- https://github.com/christoomey/vim-tmux-navigator
--
-- Pure vimscript, no config. Auto-installs its <C-h/j/k/l> and <C-\> mappings
-- when loaded. Because this file runs from the bottom of init.lua (after
-- kickstart's Section 2 registers plain window-nav mappings for the same
-- keys), the plugin's tmux-aware versions overwrite them cleanly. Outside a
-- tmux session the plugin's mappings behave exactly like nvim window-nav, so
-- there's no regression.
--
-- Requires a companion snippet in ~/.tmux.conf for cross-pane navigation.
-- See the README for the tmux side; nothing else to do in nvim.

vim.pack.add { 'https://github.com/christoomey/vim-tmux-navigator' }
