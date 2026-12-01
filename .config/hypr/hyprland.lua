-----------------
---- MODULES ----
-----------------

require("modules.monitors")
require("modules.animations")

----------------
---- COLORS ----
----------------

local colors = require("themes.catppuccin-mocha")

---------------------
---- MY PROGRAMS ----
---------------------

-- Set programs that you use
--local terminal = "ghostty"
--local fileManager = "ghostty --title=yazi-floating -e yazi"
local terminal = "kitty"
local fileManager = "kitty --title=yazi-floating -e yazi"
local menu = "wofi --normal-window --show drun"
local dmenu = "ls ~/.local/bin | wofi --normal-window --show dmenu | xargs -I {} bash ~/.local/bin{}"
--local menu = "kitty --class otter-launcher -e otter-launcher"

-------------------
---- AUTOSTART ----
-------------------

-- See https://wiki.hypr.land/Configuring/Basics/Autostart/

-- Autostart necessary processes (like notifications daemons, status bars, etc.)
-- Or execute your favorite apps at launch like this:
--
hl.on("hyprland.start", function()
	hl.exec_cmd("waybar")
	hl.exec_cmd("wpaperd -d")
	hl.exec_cmd("gsettings set org.gnome.desktop.interface gtk-theme 'catppuccin-mocha-mauve-compact'")
end)

-------------------------------
---- ENVIRONMENT VARIABLES ----
-------------------------------

-- See https://wiki.hypr.land/Configuring/Advanced-and-Cool/Environment-variables/

-- Set Hyprcursor Theme
hl.env("HYPRCURSOR_THEME", "Bibata-Modern-Ice")
hl.env("HYPRCURSOR_SIZE", "24")

-- Set Legacy XCursor Theme Fallback
hl.env("XCURSOR_SIZE", "24")
hl.env("HYPRCURSOR_SIZE", "24")

-----------------------
----- PERMISSIONS -----
-----------------------

-- See https://wiki.hypr.land/Configuring/Advanced-and-Cool/Permissions/
-- Please note permission changes here require a Hyprland restart and are not applied on-the-fly
-- for security reasons

-- hl.config({
--   ecosystem = {
--     enforce_permissions = true,
--   },
-- })

-- hl.permission("/usr/(bin|local/bin)/grim", "screencopy", "allow")
-- hl.permission("/usr/(lib|libexec|lib64)/xdg-desktop-portal-hyprland", "screencopy", "allow")
-- hl.permission("/usr/(bin|local/bin)/hyprpm", "plugin", "allow")

-----------------------
---- LOOK AND FEEL ----
-----------------------

-- Refer to https://wiki.hypr.land/Configuring/Basics/Variables/
hl.config({
	general = {
		gaps_in = 15,
		gaps_out = 30,

		border_size = 1,

		col = {
			active_border = colors.mauve,
			inactive_border = colors.surface2,
		},

		-- Set to true to enable resizing windows by clicking and dragging on borders and gaps
		resize_on_border = false,

		-- Please see https://wiki.hypr.land/Configuring/Advanced-and-Cool/Tearing/ before you turn this on
		allow_tearing = true,

		layout = "master",
	},

	decoration = {
		rounding = 10,
		rounding_power = 2,

		-- Change transparency of focused and unfocused windows
		active_opacity = 1.0,
		inactive_opacity = 1.0,

		shadow = {
			enabled = true,
			range = 4,
			render_power = 3,
			color = 0xee1a1a1a,
		},

		blur = {
			enabled = true,
			size = 5,
			passes = 1,
			vibrancy = 0.1696,
		},
	},

	animations = {
		enabled = true,
	},
})

-- See https://wiki.hypr.land/Configuring/Layouts/Dwindle-Layout/ for more
hl.config({
	dwindle = {
		preserve_split = true, -- You probably want this
	},
})

-- See https://wiki.hypr.land/Configuring/Layouts/Master-Layout/ for more
hl.config({
	master = {
		new_status = "slave",
		new_on_top = true,
		mfact = 0.60,
	},
})

-- See https://wiki.hypr.land/Configuring/Layouts/Scrolling-Layout/ for more
hl.config({
	scrolling = {
		fullscreen_on_one_column = true,
	},
})

----------------
----  MISC  ----
----------------

hl.config({
	misc = {
		force_default_wallpaper = 0, -- Set to 0 or 1 to disable the anime mascot wallpapers
		disable_hyprland_logo = true, -- If true disables the random hyprland logo / anime girl background. :(
		exit_window_retains_fullscreen = true, -- If true, closing a fullscreen window makes the next focused window fullscreen
		on_focus_under_fullscreen = 1,
	},
})

---------------
---- INPUT ----
---------------

local trackTap = false
hl.config({
	input = {
		kb_layout = "us",
		kb_variant = "",
		kb_model = "",
		kb_options = "",
		kb_rules = "",

		follow_mouse = 2,

		sensitivity = 0,
	},
})

-- Touchpad
hl.device({
	name = "dll07be:01-06cb:7a13-touchpad",
	sensitivity = 0.3,
	natural_scroll = true,
	scroll_factor = 0.3,
	tap_to_click = false,
	disable_while_typing = true,
})
hl.gesture({
	fingers = 3,
	direction = "horizontal",
	action = "workspace",
})

---------------------
---- KEYBINDINGS ----
---------------------

local mainMod = "SUPER" -- Sets "Windows" key as main modifier

hl.bind(mainMod .. " + SHIFT + RETURN", hl.dsp.exec_cmd(terminal))
hl.bind(mainMod .. " + RETURN", hl.dsp.exec_cmd("kitty kitty-stint.sh"))
hl.bind(mainMod .. " + Q", hl.dsp.exec_cmd("wlogout --buttons-per-row 5"))
hl.bind(mainMod .. " + SHIFT + Q", hl.dsp.exec_cmd("uwsm stop"))
hl.bind(mainMod .. " + X", hl.dsp.window.close())
hl.bind(mainMod .. " + W", hl.dsp.exec_cmd("wpaperctl next"))

local opacity = true
hl.bind(mainMod .. " + SHIFT + O", function()
	opacity = not opacity
	local val = opacity and 0.8 or 1.0
	hl.dispatch(hl.dsp.window.set_prop({ prop = "opacity", value = val }))
	hl.dispatch(hl.dsp.window.set_prop({ prop = "opacity_inactive", value = val }))
end)

hl.bind(
	mainMod .. " + M",
	hl.dsp.exec_cmd("command -v hyprshutdown >/dev/null 2>&1 && hyprshutdown || hyprctl dispatch 'hl.dsp.exit()'")
)
hl.bind(mainMod .. " + E", hl.dsp.exec_cmd(fileManager))
hl.bind(mainMod .. " + V", hl.dsp.window.float({ action = "toggle" }))
hl.bind(mainMod .. " + O", hl.dsp.exec_cmd(menu))
hl.bind(mainMod .. " + SHIFT + O", hl.dsp.exec_cmd(dmenu))
hl.bind(mainMod .. " + P", hl.dsp.window.pseudo())

hl.bind(mainMod .. " + SHIFT + T", function()
	trackTap = not trackTap
	hl.device({
		name = "dll07be:01-06cb:7a13-touchpad",
		tap_to_click = trackTap,
	})
	hl.notification.create({
		text = "Tap-to-click: " .. (trackTap and "ON" or "OFF"),
		color = colors.mauve,
		timeout = 1500,
	})
end, { description = "Toggle touchpad tap-to-click" })

hl.bind(mainMod .. " + F", hl.dsp.window.fullscreen({ mode = "maximized" }))
hl.bind(mainMod .. " + SHIFT + F", hl.dsp.window.fullscreen({ mode = "fullscreen" }))
hl.bind(mainMod .. " + ALT + F", hl.dsp.window.fullscreen_state({ internal = 2, client = -1 })) -- TODO fix this so it will do a windowed fullscreen toggle for videos

hl.bind("Print", hl.dsp.exec_cmd('grim -g "$(slurp)" - | swappy -f -'))
hl.bind("SUPER + Print", hl.dsp.exec_cmd("grim ~/Pictures/$(date +%Y%m%d_%H%M%S).png"))
hl.bind("CTRL + Print", hl.dsp.exec_cmd('grim -g "$(slurp -d)" - | wl-copy'))

-- Smart focus will do a cycle_next if fullscreen and a focus direction if not
local function smart_focus(direction)
	local win = hl.get_active_window()
	if win and win.fullscreen < 1 then
		hl.dispatch(hl.dsp.focus({ direction = direction }))
	else
		if direction == "down" then
			hl.dispatch(hl.dsp.window.cycle_next({ next = true }))
		elseif direction == "up" then
			hl.dispatch(hl.dsp.window.cycle_next({ next = false }))
		end
	end
end
-- Move focus with mainMod + HJKL keys
hl.bind(mainMod .. " + H", function()
	smart_focus("left")
end)
hl.bind(mainMod .. " + J", function()
	smart_focus("down")
end)
hl.bind(mainMod .. " + K", function()
	smart_focus("up")
end)
hl.bind(mainMod .. " + L", function()
	smart_focus("right")
end)

hl.bind(mainMod .. " + SHIFT + H", hl.dsp.window.move({ direction = "left" }))
hl.bind(mainMod .. " + SHIFT + J", hl.dsp.window.move({ direction = "up" }))
hl.bind(mainMod .. " + SHIFT + K", hl.dsp.window.move({ direction = "down" }))
hl.bind(mainMod .. " + SHIFT + L", hl.dsp.window.move({ direction = "right" }))

hl.bind(mainMod .. " + ALT + H", hl.dsp.workspace.move({ monitor = "-1" }))
hl.bind(mainMod .. " + ALT + L", hl.dsp.workspace.move({ monitor = "+1" }))

-- Switch workspaces with mainMod + [0-9]
-- Move active window to a workspace with mainMod + SHIFT + [0-9]
for i = 1, 10 do
	local key = i % 10 -- 10 maps to key 0
	hl.bind(mainMod .. " + " .. key, hl.dsp.focus({ workspace = i }))
	hl.bind(mainMod .. " + SHIFT + " .. key, hl.dsp.window.move({ workspace = i }))
end

-- Scroll through existing workspaces with mainMod + scroll
hl.bind(mainMod .. " + mouse_down", hl.dsp.focus({ workspace = "e+1" }))
hl.bind(mainMod .. " + mouse_up", hl.dsp.focus({ workspace = "e-1" }))

-- Move/resize windows with mainMod + LMB/RMB and dragging
hl.bind(mainMod .. " + mouse:272", hl.dsp.window.drag(), { mouse = true })
hl.bind(mainMod .. " + mouse:273", hl.dsp.window.resize(), { mouse = true })

-- Laptop multimedia keys for volume and LCD brightness
hl.bind(
	"XF86AudioRaiseVolume",
	hl.dsp.exec_cmd("wpctl set-volume -l 1 @DEFAULT_AUDIO_SINK@ 5%+"),
	{ locked = true, repeating = true }
)
hl.bind(
	"XF86AudioLowerVolume",
	hl.dsp.exec_cmd("wpctl set-volume @DEFAULT_AUDIO_SINK@ 5%-"),
	{ locked = true, repeating = true }
)
hl.bind(
	"XF86AudioMute",
	hl.dsp.exec_cmd("wpctl set-mute @DEFAULT_AUDIO_SINK@ toggle"),
	{ locked = true, repeating = true }
)
hl.bind(
	"XF86AudioMicMute",
	hl.dsp.exec_cmd("wpctl set-mute @DEFAULT_AUDIO_SOURCE@ toggle"),
	{ locked = true, repeating = true }
)
hl.bind("XF86MonBrightnessUp", hl.dsp.exec_cmd("brightnessctl -e4 -n2 set 5%+"), { locked = true, repeating = true })
hl.bind("XF86MonBrightnessDown", hl.dsp.exec_cmd("brightnessctl -e4 -n2 set 5%-"), { locked = true, repeating = true })

-- Requires playerctl
hl.bind("XF86AudioNext", hl.dsp.exec_cmd("playerctl next"), { locked = true })
hl.bind("XF86AudioPause", hl.dsp.exec_cmd("playerctl play-pause"), { locked = true })
hl.bind("XF86AudioPlay", hl.dsp.exec_cmd("playerctl play-pause"), { locked = true })
hl.bind("XF86AudioPrev", hl.dsp.exec_cmd("playerctl previous"), { locked = true })

--------------------------------
---- WINDOWS AND WORKSPACES ----
--------------------------------

-- Ignore maximize requests from all apps. You'll probably like this.
hl.window_rule({
	name = "suppress-maximize-events",
	match = { class = ".*" },

	suppress_event = "maximize",
})

-- Fix some dragging issues with XWayland
hl.window_rule({
	name = "fix-xwayland-drags",
	match = {
		class = "^$",
		title = "^$",
		xwayland = true,
		float = true,
		fullscreen = false,
		pin = false,
	},

	no_focus = true,
})

-- Hyprland-run windowrule
hl.window_rule({
	name = "move-hyprland-run",
	match = { class = "hyprland-run" },

	move = "20 monitor_h-120",
	float = true,
})

-- Force the Kitty/Ghostty Yazi instance to float and center
hl.window_rule({
	name = "yazi",
	match = {
		class = "^(kitty|com.mitchellh.ghostty)$",
		title = "^(yazi-floating)$",
	},
	float = true,
	center = true,
	size = { "(monitor_w*0.8)", "(monitor_h*0.8)" },
})

hl.window_rule({
	name = "otter",
	match = {
		class = "^(otter-launcher)$",
	},
	float = true,
	center = true,
	size = { 600, 400 },
})

hl.window_rule({
	name = "wofi",
	match = {
		class = "^(wofi)$",
	},
	opacity = "0.8",
	float = true,
	center = true,
})
--hl.layerrule = {
--    "blur, wofi",
--    "ignorealpha 0.5, wofi"
--}

-- Float Bitwarden popup
local bwWidth = 480
hl.window_rule({
	name = "bitwarden",
	match = {
		class = ".*nngceckbapebfimnlniiiahkandclblb.*",
	},
	float = true,
	center = true,
	immediate = true,
	no_blur = true,
	size = { bwWidth, "(monitor_h * 0.8)" },
})
