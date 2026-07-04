-- kanagawa.nvim: colorscheme
-- https://github.com/rebelot/kanagawa.nvim
--
-- Kickstart Section 4 installs tokyonight and applies it. We install kanagawa
-- here (after all upstream plugins have loaded) and call :colorscheme kanagawa
-- at the end, which overrides tokyonight for the rest of the session.
--
-- No `priority = 1000` needed: vim.pack has no priority system, and this file
-- is loaded from the bottom of init.lua (`require 'custom.plugins'`) after
-- every other plugin, so it wins by ordering alone.

vim.pack.add { 'https://github.com/rebelot/kanagawa.nvim' }

require('kanagawa').setup {
  compile = false,             -- enable compiling the colorscheme for faster startup
  undercurl = true,            -- enable undercurls
  commentStyle = { italic = true },
  functionStyle = {},
  keywordStyle = { italic = true },
  statementStyle = { bold = true },
  typeStyle = {},
  transparent = true,          -- do not set background color
  dimInactive = false,         -- dim inactive window `:h hl-NormalNC`
  terminalColors = true,       -- define vim.g.terminal_color_{0,17}
  colors = {                   -- add/modify theme and palette colors
    palette = {},
    theme = {
      wave = {},
      lotus = {},
      dragon = {},
      all = { ui = { bg_gutter = 'none' } },
    },
  },
  overrides = function(colors) -- add/modify highlights
    local theme = colors.theme
    return {
      NormalFloat = { bg = 'none' },
      FloatBorder = { bg = 'none' },
      FloatTitle  = { bg = 'none' },

      -- Save an hlgroup with dark background and dimmed foreground so that
      -- you can use it where you still want darker windows. E.g.:
      --   autocmd TermOpen * setlocal winhighlight=Normal:NormalDark
      NormalDark = { fg = theme.ui.fg_dim, bg = theme.ui.bg_m3 },

      -- Plugins that open floats will link to NormalFloat by default; set
      -- their background accordingly if you wish to keep them dark and
      -- borderless.
      LazyNormal              = { bg = theme.ui.bg_m3, fg = theme.ui.fg_dim },
      MasonNormal             = { bg = theme.ui.bg_m3, fg = theme.ui.fg_dim },
      TelescopeTitle          = { fg = theme.ui.special, bold = true },
      TelescopePromptNormal   = { bg = theme.ui.bg_p1 },
      TelescopePromptBorder   = { fg = theme.ui.bg_p1, bg = theme.ui.bg_p1 },
      TelescopeResultsNormal  = { fg = theme.ui.fg_dim, bg = theme.ui.bg_m1 },
      TelescopeResultsBorder  = { fg = theme.ui.bg_m1, bg = theme.ui.bg_m1 },
      TelescopePreviewNormal  = { bg = theme.ui.bg_dim },
      TelescopePreviewBorder  = { bg = theme.ui.bg_dim, fg = theme.ui.bg_dim },
    }
  end,
  theme = 'wave',              -- Load "wave" theme when 'background' option is not set
  background = {               -- map the value of 'background' option to a theme
    dark = 'wave',             -- try "dragon" !
    light = 'lotus',
  },
}

-- setup must be called before loading
vim.cmd.colorscheme 'kanagawa'

-- Extra tweaks applied after the colorscheme:
vim.cmd.hi 'Comment gui=none'
vim.cmd.hi 'Visual guibg=#2d4861'  -- a little brighter
-- vim.cmd.hi 'Visual guibg=#2d4f67' -- a lot brighter
-- vim.cmd.hi 'Visual guibg=#ff9e3b'
