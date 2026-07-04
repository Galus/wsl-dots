local wezterm = require 'wezterm'

-- wezterm.log_info("hello world! my name is " .. wezterm.hostname())
local config = wezterm.config_builder()
config.front_end = "WebGpu"

config.color_scheme = 'Tokyo Night'
config.window_background_opacity = 0.9
-- config.window_decorations = 'RESIZE'
config.window_decorations = "INTEGRATED_BUTTONS|RESIZE"

wezterm.on('update-status', function(window)
    -- Grab the utf8 character for the "powerline" left facing
    -- solid arrow.
    local SOLID_LEFT_ARROW = utf8.char(0xe0b2)

    -- Grab the current window's configuration, and from it the
    -- palette (this is the combination of your chosen colour scheme
    -- including any overrides).
    local color_scheme = window:effective_config().resolved_palette
    local bg = color_scheme.background
    local fg = color_scheme.foreground

    window:set_right_status(wezterm.format({
      -- First, we draw the arrow...
      { Background = { Color = 'none' } },
      { Foreground = { Color = fg } },
      { Text = SOLID_LEFT_ARROW },
      -- Then we draw our text
      { Background = { Color = bg } },
      { Foreground = { Color = fg } },
      { Text = ' ' .. wezterm.hostname() .. ' ' },
    }))
  end)

config.default_domain = 'WSL:Ubuntu'
config.audible_bell = 'Disabled'

config.visual_bell = {
  fade_in_function = 'EaseIn',
  fade_in_duration_ms = 150,
  fade_out_function = 'EaseOut',
  fade_out_duration_ms = 150,
}

config.colors = {
  visual_bell = '#202020',
}

-- kanagawa color theme
config.force_reverse_video_cursor = true
-- config.colors = {
--     foreground = "#dcd7ba",
--     background = "#1f1f28",

--     cursor_bg = "#c8c093",
--     cursor_fg = "#c8c093",
--     cursor_border = "#c8c093",

--     selection_fg = "#c8c093",
--     selection_bg = "#2d4f67",

--     scrollbar_thumb = "#16161d",
--     split = "#16161d",

--     ansi = { "#090618", "#c34043", "#76946a", "#c0a36e", "#7e9cd8", "#957fb8", "#6a9589", "#c8c093" },
--     brights = { "#727169", "#e82424", "#98bb6c", "#e6c384", "#7fb4ca", "#938aa9", "#7aa89f", "#dcd7ba" },
--     indexed = { [16] = "#ffa066", [17] = "#ff5d62" },
-- }

config.use_fancy_tab_bar = false
config.status_update_interval = 1000

-- config.unicode_version = 14
-- config.font = wezterm.font 'MesloLGS Nerd Font'
--
-- config.allow_square_glyphs_to_overflow_width = "Never"
-- config.font = wezterm.font_with_fallback {
--     'MesloLGS Nerd Font',
--     {
--       family = 'JetBrains Mono',
--       harfbuzz_features = { 'calt=0', 'clig=0', 'liga=0' },
--     },
--     { family = 'Terminus', weight = 'Bold' },
--     { family = 'Microsoft YaHei', scale = 1.5 },
--     'Noto Color Emoji',
-- }
config.integrated_title_buttons = { 'Hide', 'Maximize', 'Close' }

config.keys = {
  {
    key = 'h',
    mods = 'ALT',
    action = wezterm.action.ActivateTabRelative(-1),
  },
  {
    key = 'l',
    mods = 'ALT',
    action = wezterm.action.ActivateTabRelative(1),
  },
}


return config
