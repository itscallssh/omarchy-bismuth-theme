-- Bismuth: oxide colours that slowly turn around the focused window, and
-- windows that open the way a crystal grows, a quick rise that settles.
-- Appearance > Animations still turns every bit of this off.

local oxide = { "rgba(ecc56cff)", "rgba(ff7fa8ff)", "rgba(c38cffff)", "rgba(7299ffff)", "rgba(62cfe0ff)", "rgba(ecc56cff)" }
local active_border_color = { colors = oxide, angle = 45 }
local inactive_border_color = { colors = { "rgba(3a3346cc)", "rgba(262130cc)" }, angle = 45 }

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
    -- A faint oxide halo around the focused window, turning with its border.
    shadow = {
      enabled = true,
      range = 18,
      render_power = 3,
      color = {
        colors = { "rgba(ecc56c38)", "rgba(ff7fa838)", "rgba(c38cff38)", "rgba(7299ff38)", "rgba(62cfe038)", "rgba(ecc56c38)" },
        angle = 45,
      },
      color_inactive = "rgba(0b0a0e99)",
    },

    -- A thin inner sheen, the light catching the crystal's edge.
    glow = {
      enabled = true,
      range = 5,
      render_power = 4,
      color = {
        colors = { "rgba(ecc56c22)", "rgba(ff7fa822)", "rgba(c38cff22)", "rgba(7299ff22)", "rgba(62cfe022)", "rgba(ecc56c22)" },
        angle = 45,
      },
      color_inactive = "rgba(00000000)",
    },
  },
})

-- Crystal growth: rises a touch past its size, then settles.
hl.curve("bismuthGrow", { type = "bezier", points = { { 0.16, 1.12 }, { 0.3, 1 } } })
hl.curve("bismuthSettle", { type = "bezier", points = { { 0.22, 1 }, { 0.36, 1 } } })
hl.curve("bismuthFall", { type = "bezier", points = { { 0.55, 0 }, { 0.8, 0.45 } } })
hl.curve("bismuthTurn", { type = "bezier", points = { { 0, 0 }, { 1, 1 } } })

hl.animation({ leaf = "windowsIn", enabled = true, speed = 3.6, bezier = "bismuthGrow", style = "popin 82%" })
hl.animation({ leaf = "windowsOut", enabled = true, speed = 1.6, bezier = "bismuthFall", style = "popin 88%" })
hl.animation({ leaf = "windowsMove", enabled = true, speed = 3.2, bezier = "bismuthSettle" })
hl.animation({ leaf = "layersIn", enabled = true, speed = 2.8, bezier = "bismuthSettle", style = "popin 94%" })
hl.animation({ leaf = "workspaces", enabled = true, speed = 3.4, bezier = "bismuthSettle", style = "slidefade 12%" })

-- The oxide turns once every ten seconds: slow enough to feel alive, never busy.
hl.animation({ leaf = "border", enabled = true, speed = 3, bezier = "bismuthSettle" })
hl.animation({ leaf = "borderangle", enabled = true, speed = 100, bezier = "bismuthTurn", style = "loop" })
hl.animation({ leaf = "shadowangle", enabled = true, speed = 100, bezier = "bismuthTurn", style = "loop" })
hl.animation({ leaf = "glowangle", enabled = true, speed = 100, bezier = "bismuthTurn", style = "loop" })
