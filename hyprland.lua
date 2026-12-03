-- Stillwater: slate-to-cream borders, soft depth shadows, and gentle corners.
-- Omarchy loads this before your hypr/looknfeel.lua and toggles, so your own
-- settings (for example the sharp-corners toggle) still take precedence.

local active_border_color = { colors = { "rgba(8ea7c0ee)", "rgba(e2d6bfee)" }, angle = 45 }
local inactive_border_color = "rgba(39414bcc)"

hl.config({
  general = {
    col = {
      active_border = active_border_color,
      inactive_border = inactive_border_color,
    },
  },

  group = {
    col = {
      border_active = active_border_color,
      border_inactive = inactive_border_color,
    },
  },

  decoration = {
    rounding = 6,
    rounding_power = 3,

    shadow = {
      enabled = true,
      range = 22,
      render_power = 3,
      color = "rgba(080b10b3)",
      color_inactive = "rgba(080b1066)",
    },
  },
})
