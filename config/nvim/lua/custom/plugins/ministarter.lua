-- mini.starter: dashboard/starter screen
-- Part of mini.nvim (already installed by kickstart Section 4).
--
-- Requires fortune.nvim (see fortune.lua) for the random quote in the header.
--
-- Header and footer are functions so the greeting, fortune, and timestamp
-- re-evaluate every time the starter buffer is opened (e.g. after :enew),
-- instead of being frozen at startup.

local ascii_header = table.concat({
  ' ██████╗  █████╗ ██╗     ██╗   ██╗███████╗██╗   ██╗██╗███╗   ███╗',
  '██╔════╝ ██╔══██╗██║     ██║   ██║██╔════╝██║   ██║██║████╗ ████║',
  '██║  ███╗███████║██║     ██║   ██║███████╗██║   ██║██║██╔████╔██║',
  '██║   ██║██╔══██║██║     ██║   ██║╚════██║╚██╗ ██╔╝██║██║╚██╔╝██║',
  '╚██████╔╝██║  ██║███████╗╚██████╔╝███████║ ╚████╔╝ ██║██║ ╚═╝ ██║',
  ' ╚═════╝ ╚═╝  ╚═╝╚══════╝ ╚═════╝ ╚══════╝  ╚═══╝  ╚═╝╚═╝     ╚═╝',
}, '\n')

local greeting = function()
  local hour = tonumber(vim.fn.strftime '%H')
  -- [04:00, 12:00) - morning, [12:00, 20:00) - afternoon, [20:00, 04:00) - evening
  local part_id = math.floor((hour + 4) / 8) + 1
  local day_part = ({ 'evening', 'morning', 'afternoon', 'evening' })[part_id]
  local username = (vim.uv.os_get_passwd() or {}).username or vim.env.USER or 'USERNAME'
  return ('Good %s, %s'):format(day_part, username)
end

local random_fortune = function()
  local ok, fortune = pcall(require, 'fortune')
  if not ok then return '' end
  return table.concat(fortune.get_fortune(), '\n')
end

local header = function()
  return ascii_header .. '\n' .. greeting() .. '\n' .. random_fortune()
end

local default_footer = [[
Type query to filter items
<BS> deletes latest character from query
<Esc> resets current query
<Down/Up>, <C-n/p>, <M-j/k> move current item
<CR> executes action of current item
<C-c> closes this buffer]]

local footer = function()
  local info = '  Neovim loaded ' .. vim.fn.strftime '%H:%M' .. ' on ' .. vim.fn.strftime '%d/%m/%Y' .. " '"
  return info .. '\n' .. default_footer
end

require('mini.starter').setup {
  header = header,
  footer = footer,
}
