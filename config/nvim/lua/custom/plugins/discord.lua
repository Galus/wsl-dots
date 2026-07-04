-- cord.nvim: Discord Rich Presence for Neovim
-- https://github.com/vyfor/cord.nvim
--
-- Installed per the vim.pack instructions from the README. cord auto-loads
-- with defaults; calling setup() is optional. The server binary is fetched
-- automatically from GitHub Releases on first run (requires `curl` on PATH).
--
-- WSL note: the Windows Discord client's IPC socket is not exposed to WSL
-- by default. Cord will install and run cleanly, but presence updates won't
-- reach Discord until an IPC bridge is set up. See:
--   https://github.com/vyfor/cord.nvim/wiki/Special-Environments#-running-inside-wsl

vim.pack.add { 'https://github.com/vyfor/cord.nvim' }
