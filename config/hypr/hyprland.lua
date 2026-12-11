-- Hyprland Lua Configuration
-- Refer to https://wiki.hypr.land/Configuring/Start/ for documentation

------------------
---- MONITORS ----
------------------

hl.monitor({
    output   = "eDP-1",
    mode     = "1920x1080@60",
    position = "auto",
    scale    = 1,
})

hl.monitor({
    output   = "HDMI-A-1",
    mode     = "1920x1080@60",
    position = "auto",
    scale    = 1,
})

hl.monitor({
    output    = "DVI-I-1",
    mode      = "1366x768@60",
    position  = "-1080x0",
    scale     = 1
})


---------------------
---- MY PROGRAMS ----
---------------------

local terminal    = "kitty"
local fileManager = "luciole"
local menu        = "wofi --show drun"


-------------------
---- AUTOSTART ----
-------------------

hl.on("hyprland.start", function()
    hl.exec_cmd("qs-wallpaperpicker")

    -- password pop-up for apps that need admin rights, and idle -> lock/screen off/suspend
    hl.exec_cmd("systemctl --user start hyprpolkitagent")
    hl.exec_cmd("hypridle")

    -- Load plugins. hyprpm reload exits with an error when plugins aren't built yet
    -- (first login) or were built for an older Hyprland (after an update), so only
    -- then open the setup window, which runs hyprpm update and rebuilds them.
    local home = os.getenv("HOME")
    hl.exec_cmd("hyprpm reload -n || kitty --title a4w-setup -e " .. home .. "/.local/bin/a4w-first-login")
end)


-------------------------------
---- ENVIRONMENT VARIABLES ----
-------------------------------

hl.env("XCURSOR_SIZE", "24")
hl.env("HYPRCURSOR_SIZE", "24")

-- install.sh puts qs-wallpaperpicker in ~/.local/bin; make sure Hyprland finds it however
-- it was started (not only from a bash login that read ~/.bashrc)
local local_bin = os.getenv("HOME") .. "/.local/bin"
if not (":" .. (os.getenv("PATH") or "") .. ":"):find(":" .. local_bin .. ":", 1, true) then
    hl.env("PATH", local_bin .. ":" .. (os.getenv("PATH") or "/usr/local/bin:/usr/bin"))
end

-- Java apps (Android Studio, Eclipse) show blank grey windows on tiling
-- window managers without this (see the Arch Wiki "Android" page)
hl.env("_JAVA_AWT_WM_NONREPARENTING", "1")


-----------------------
---- LOOK AND FEEL ----
-----------------------

-- Colours follow the wallpaper: qs-wallpaperpicker runs matugen on each new
-- wallpaper, which writes this file (template in ~/.config/matugen) and reloads
-- Hyprland. Falls back to the old fixed green palette if it's missing.
local colors = {
    border_active   = "rgb(196D19)",
    border_inactive = "rgb(07160D)",
    shadow          = "rgba(1a1a1aee)",
    expo_bg         = "rgb(111111)",
    expo_active     = "rgb(196D19)",
    expo_inactive   = "rgb(07160D)",
}
do
    local ok, generated = pcall(dofile, os.getenv("HOME") .. "/.cache/matugen/hypr-colors.lua")
    if ok and type(generated) == "table" then
        for k, v in pairs(generated) do colors[k] = v end
    end
end

hl.config({
    general = {
        gaps_in  = 5,
        gaps_out = 20,

        border_size = 2,

        col = {
            active_border   = colors.border_active,
            inactive_border = colors.border_inactive,
        },

        resize_on_border = false,
        allow_tearing    = false,
        layout           = "dwindle",
    },

    decoration = {
        rounding       = 10,
        rounding_power = 2,

        active_opacity   = 1.0,
        inactive_opacity = 0.95,

        shadow = {
            enabled      = true,
            range        = 4,
            render_power = 3,
            color        = colors.shadow,
        },

        blur = {
            enabled  = true,
            size     = 3,
            passes   = 1,
            vibrancy = 0.1696,
        },

        -- Wobbly windows (new in 0.57): windows jelly-wobble when dragged.
        -- Raise intensity for more wobble, damping to settle faster.
        wobble = {
            enabled   = true,
            intensity = 0.2,   -- default
            stiffness = 200,   -- default; higher = snappier
            damping   = 12,    -- default; higher = less bounce
        },
    },

    animations = {
        enabled = true,
    },
})

-- Animation Beziers
hl.curve("easeOutQuint",   { type = "bezier", points = { {0.23, 1},    {0.32, 1} } })
hl.curve("easeInOutCubic", { type = "bezier", points = { {0.65, 0.05}, {0.36, 1} } })
hl.curve("linear",         { type = "bezier", points = { {0, 0},       {1, 1}    } })
hl.curve("almostLinear",   { type = "bezier", points = { {0.5, 0.5},   {0.75, 1} } })
hl.curve("quick",          { type = "bezier", points = { {0.15, 0},    {0.1, 1}  } })

-- Animation Assignments
hl.animation({ leaf = "global",        enabled = true, speed = 10,   bezier = "default" })
hl.animation({ leaf = "border",        enabled = true, speed = 5.39, bezier = "easeOutQuint" })
hl.animation({ leaf = "windows",       enabled = true, speed = 4.79, bezier = "easeOutQuint" })
hl.animation({ leaf = "windowsIn",     enabled = true, speed = 4.1,  bezier = "easeOutQuint",  style = "popin 87%" })
hl.animation({ leaf = "windowsOut",    enabled = true, speed = 1.49, bezier = "linear",        style = "popin 87%" })
hl.animation({ leaf = "fadeIn",        enabled = true, speed = 1.73, bezier = "almostLinear" })
hl.animation({ leaf = "fadeOut",       enabled = true, speed = 1.46, bezier = "almostLinear" })
hl.animation({ leaf = "fade",          enabled = true, speed = 3.03, bezier = "quick" })
hl.animation({ leaf = "layers",        enabled = true, speed = 3.81, bezier = "easeOutQuint" })
hl.animation({ leaf = "layersIn",      enabled = true, speed = 4,    bezier = "easeOutQuint",  style = "fade" })
hl.animation({ leaf = "layersOut",     enabled = true, speed = 1.5,  bezier = "linear",        style = "fade" })
hl.animation({ leaf = "fadeLayersIn",  enabled = true, speed = 1.79, bezier = "almostLinear" })
hl.animation({ leaf = "fadeLayersOut", enabled = true, speed = 1.39, bezier = "almostLinear" })
hl.animation({ leaf = "workspaces",    enabled = true, speed = 4,    bezier = "easeOutQuint",  style = "slide" })
hl.animation({ leaf = "workspacesIn",  enabled = true, speed = 4,    bezier = "easeOutQuint",  style = "slide" })
hl.animation({ leaf = "workspacesOut", enabled = true, speed = 4,    bezier = "easeOutQuint",  style = "slide" })
hl.animation({ leaf = "zoomFactor",    enabled = true, speed = 7,    bezier = "quick" })

-- Layout configurations
hl.config({
    dwindle = {
        preserve_split = true,
    },
    master = {
        new_status = "master",
    },
    misc = {
        -- No built-in anime wallpaper/logo flashing at login before
        -- qs-wallpaperpicker draws the real one: just this plain colour.
        force_default_wallpaper = 0,
        disable_hyprland_logo   = true,
        background_color        = 0x000000,
    },
})


---------------
---- INPUT ----
---------------

hl.config({
    input = {
        kb_layout  = "us",
        kb_variant = "",
        kb_model   = "",
        kb_options = "",
        kb_rules   = "",

        follow_mouse = 1,
        sensitivity  = 0,

        touchpad = {
            natural_scroll = false,
        },
    },
})

hl.gesture({
    fingers   = 3,
    direction = "horizontal",
    action    = "workspace",
})

hl.device({
    name        = "epic-mouse-v1",
    sensitivity = -0.5,
})


-----------------
---- PLUGINS ----
-----------------

-- Plugins are managed and reloaded via hyprpm in autostart

hl.config({
    plugin = {
        hyprexpo = {
            columns          = 3,
            gaps_in          = 5,
            gaps_out         = 0,
            bg_col           = colors.expo_bg,
            workspace_method = "first 1",

            -- Numbering off
            label_enable = 0,

            -- Selected / non-selected tile colors, from the wallpaper (see above)
            border_color_current = colors.expo_active,  -- selected
            border_color_focus   = colors.expo_active,  -- keyboard-selected
            border_color_hover   = colors.expo_active,  -- mouse-hovered
            border_color         = colors.expo_inactive, -- non-selected
        },
    },
})


---------------------
---- KEYBINDINGS ----
---------------------

local mainMod = "ALT"

-- Core Apps & Window Controls
hl.bind(mainMod .. " + T", hl.dsp.exec_cmd(terminal))
hl.bind(mainMod .. " + Q", hl.dsp.window.close())
hl.bind(mainMod .. " + E", hl.dsp.exec_cmd(fileManager))
hl.bind(mainMod .. " + R", hl.dsp.exec_cmd(menu))

-- Utilities
hl.bind(mainMod .. " + C", hl.dsp.exec_cmd("hyprpicker -a"))
hl.bind(mainMod .. " + S", hl.dsp.exec_cmd("hyprshot -m region -z --clipboard-only"))

-- Hyprexpo Binds
hl.bind(mainMod .. " + tab", function()
    if hl.plugin and hl.plugin.hyprexpo then
        hl.plugin.hyprexpo.expo("toggle")
    end
end)

-- Focus Movement
hl.bind(mainMod .. " + left",  hl.dsp.focus({ direction = "left" }))
hl.bind(mainMod .. " + right", hl.dsp.focus({ direction = "right" }))
hl.bind(mainMod .. " + up",    hl.dsp.focus({ direction = "up" }))
hl.bind(mainMod .. " + down",  hl.dsp.focus({ direction = "down" }))

-- Switch & Move Workspaces (1-10)
for i = 1, 10 do
    local key = i % 10
    hl.bind(mainMod .. " + " .. key,         hl.dsp.focus({ workspace = i }))
    hl.bind(mainMod .. " + SHIFT + " .. key, hl.dsp.window.move({ workspace = i }))
end

-- Window Drag & Resize via Mouse
hl.bind(mainMod .. " + mouse:272", hl.dsp.window.drag(),   { mouse = true })
hl.bind(mainMod .. " + mouse:273", hl.dsp.window.resize(), { mouse = true })

-- Laptop multimedia keys
hl.bind("XF86AudioRaiseVolume",  hl.dsp.exec_cmd("wpctl set-volume -l 1 @DEFAULT_AUDIO_SINK@ 5%+"), { locked = true, repeating = true })
hl.bind("XF86AudioLowerVolume",  hl.dsp.exec_cmd("wpctl set-volume @DEFAULT_AUDIO_SINK@ 5%-"),      { locked = true, repeating = true })
hl.bind("XF86AudioMute",         hl.dsp.exec_cmd("wpctl set-mute @DEFAULT_AUDIO_SINK@ toggle"),     { locked = true, repeating = true })
hl.bind("XF86AudioMicMute",      hl.dsp.exec_cmd("wpctl set-mute @DEFAULT_AUDIO_SOURCE@ toggle"),   { locked = true, repeating = true })
hl.bind("XF86MonBrightnessUp",   hl.dsp.exec_cmd("brightnessctl -e4 -n2 set 5%+"),                  { locked = true, repeating = true })
hl.bind("XF86MonBrightnessDown", hl.dsp.exec_cmd("brightnessctl -e4 -n2 set 5%-"),                  { locked = true, repeating = true })

--wallpaper
hl.bind(mainMod .. " + W", hl.dsp.exec_cmd("qs-wallpaperpicker toggle"))

--lock screen (hypridle.conf turns this into hyprlock)
hl.bind(mainMod .. " + L", hl.dsp.exec_cmd("loginctl lock-session"))


----------------------
---- WINDOW RULES ----
----------------------

-- Ignore maximize requests from apps, so new windows (kitty, Discord, ...) tile
-- normally instead of opening maximised. From Hyprland's stock example config.
hl.window_rule({
    name  = "suppress-maximize-events",
    match = { class = ".*" },
    suppress_event = "maximize",
})
