local wezterm = require("wezterm")
local mux = wezterm.mux
local config = {}

wezterm.on("gui-startup", function(cmd)
	local tab, pane, window = mux.spawn_window(cmd or {})
	window:gui_window():maximize()
end)

config.color_scheme = "Catppuccin Mocha"
config.force_reverse_video_cursor = true

config.hide_mouse_cursor_when_typing = true
config.hide_tab_bar_if_only_one_tab = true

config.font = wezterm.font_with_fallback({
	{
		family = "JetBrainsMono Nerd Font",
		weight = "Medium",
	},
	"Twemoji Mozilla",
})
config.font_size = 10

config.use_fancy_tab_bar = false
config.tab_max_width = 60
config.colors = {
	selection_fg = "rgb(137, 180, 250)",
	selection_bg = "rgba(137, 180, 250, 30%)",

	tab_bar = {
		background = "#11111b",

		active_tab = {
			bg_color = "#89b4fa",
			fg_color = "#11111b",

			intensity = "Bold",
			underline = "None",
			italic = false,
			strikethrough = false,
		},

		inactive_tab = {
			bg_color = "#181825",
			fg_color = "#cdd6f4",

			intensity = "Normal",
			underline = "None",
			italic = true,
			strikethrough = false,
		},
	},
}
config.window_frame = {
	font = wezterm.font({ family = "JetBrainsMono Nerd Font Mono", weight = "Bold" }),
	font_size = 8.0,

	active_titlebar_bg = "#11111b",
	inactive_titlebar_bg = "#ff0000",
}

config.default_prog = { "powershell.exe" }

return config
