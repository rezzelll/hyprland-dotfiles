hl.monitor({
  output   = "",
  mode     = "preferred",
  position = "auto",
  scale    = "auto",
})

require("modules.autostart")
require("modules.keybinds")

-------------------------------
---- ENVIRONMENT VARIABLES ----
-------------------------------
hl.env("QT_QPA_PLATFORMTHEME", "qt6ct")
hl.env("XCURSOR_SIZE", "24")
hl.env("HYPRCURSOR_SIZE", "24")
hl.env("QT_STYLE_OVERRIDE", "kvantum")
-----------------------
---- LOOK AND FEEL ----
-----------------------

hl.config({
  general = {
    gaps_in          = 4,
    gaps_out         = 10,

    border_size      = 2,

    -- Nord Color Scheme
    col              = {
      active_border   = { colors = { "rgba(88C0D0ee)", "rgba(81A1C1ee)" }, angle = 45 },
      inactive_border = "rgba(4C566Aaa)",
    },

    resize_on_border = false,
    allow_tearing    = false,
    layout           = "dwindle",
  },

  decoration = {
    rounding         = 12,
    rounding_power   = 2,

    active_opacity   = 0.95,
    inactive_opacity = 0.88,

    shadow           = {
      enabled      = true,
      range        = 12,
      render_power = 3,
      color        = 0x442e3440, -- Nord Polar Night Shadow
    },

    -- Heavy Gaussian-like Blur Configuration (Fixed)
    blur             = {
      enabled           = true,
      size              = 8,
      passes            = 3,
      vibrancy          = 0.2,
      new_optimizations = true,
      popups            = true, -- Menggantikan 'popovers' yang deprecated/invalid
    },
  },

  animations = {
    enabled = true,
  },
})

-- Custom Beziers for Slick & Smooth Animations
hl.curve("backOut", { type = "bezier", points = { { 0.34, 1.56 }, { 0.64, 1 } } })
hl.curve("backIn", { type = "bezier", points = { { 0.36, 0 }, { 0.66, -0.56 } } })
hl.curve("easeOutCirc", { type = "bezier", points = { { 0, 0.55 }, { 0.45, 1 } } })
hl.curve("easeOutExpo", { type = "bezier", points = { { 0.16, 1 }, { 0.3, 1 } } })

-- Fancy Smooth Animations Configuration
hl.animation({ leaf = "global", enabled = true, speed = 10, bezier = "easeOutExpo" })
hl.animation({ leaf = "windowsIn", enabled = true, speed = 4, bezier = "backOut", style = "popin 80%" })
hl.animation({ leaf = "windowsOut", enabled = true, speed = 3, bezier = "backIn", style = "popin 80%" })
hl.animation({ leaf = "windowsMove", enabled = true, speed = 4, bezier = "easeOutExpo" })
hl.animation({ leaf = "fadeIn", enabled = true, speed = 3, bezier = "easeOutCirc" })
hl.animation({ leaf = "fadeOut", enabled = true, speed = 3, bezier = "easeOutCirc" })
hl.animation({ leaf = "workspaces", enabled = true, speed = 5, bezier = "easeOutExpo", style = "slide" })

-----------------
---- LAYOUTS ----
-----------------

hl.config({
  dwindle = {
    preserve_split = true,
    force_split    = 2,
  },

  master = {
    new_status = "master",
    mfact      = 0.55,
  },

  scrolling = {
    fullscreen_on_one_column = true,
  },
})

----------------
----  MISC  ----
----------------

hl.config({
  misc = {
    force_default_wallpaper = 0,
    disable_hyprland_logo   = true,
  },
})

---------------
---- INPUT ----
---------------

hl.config({
  input = {
    kb_layout    = "us",
    follow_mouse = 1,
    sensitivity  = 0,

    touchpad     = {
      natural_scroll = false,
    },
  },
})

hl.gesture({
  fingers = 3,
  direction = "horizontal",
  action = "workspace"
})

hl.device({
  name        = "epic-mouse-v1",
  sensitivity = -0.5,
})

--------------------------------
---- WINDOWS AND WORKSPACES ----
--------------------------------

hl.window_rule({
  name           = "suppress-maximize-events",
  match          = { class = ".*" },
  suppress_event = "maximize",
})

hl.window_rule({
  name     = "fix-xwayland-drags",
  match    = {
    class      = "^$",
    title      = "^$",
    xwayland   = true,
    float      = true,
    fullscreen = false,
    pin        = false,
  },
  no_focus = true,
})

hl.window_rule({
  name  = "move-hyprland-run",
  match = { class = "hyprland-run" },
  move  = "20 monitor_h-120",
  float = true,
})
