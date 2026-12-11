-- # See https://wiki.hyprland.org/Configuring/Window-Rules/ for more
hl.window_rule({
	name = "prevent maximize",
	match = {
		class = "*",
	},
	fullscreen = false,
})
hl.window_rule({
	name = "steam prevent float",
	match = {
		initial_title = "^Steam",
	},
	float = false,
})
hl.window_rule({
	name = "steam float children",
	match = {
		class = "^steam.*",
		initial_title = "negative:^Steam$",
	},
	float = true,
})
hl.window_rule({
	name = "qBittorrent",
	match = {
		class = ".+qBittorrent$",
	},
	workspace = "10 silent",
})
hl.window_rule({
	name = "hexchat",
	match = {
		class = "Hexchat",
	},
	workspace = "10 silent",
})
hl.window_rule({
	name = "discord",
	match = {
		initial_title = ".iscord",
	},
	workspace = "2 silent",
})
hl.window_rule({
	name = "runescape",
	match = {
		initial_title = "RuneLite",
	},
	float = true,
})
