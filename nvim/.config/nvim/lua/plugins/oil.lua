return {
	"stevearc/oil.nvim",
	lazy = false,
	dependencies = { "nvim-mini/mini.icons" },
	opts = {
		default_file_explorer = true,
		columns = { "icon" },
		view_options = {
			show_hidden = true,
		},
		skip_confirm_for_simple_edits = false,
	},
}
