return {
	"stevearc/dressing.nvim",
	event = "VeryLazy",
	dependencies = {
		"nvim-telescope/telescope.nvim",
	},
	opts = {
		input = {
			enabled = true,
		},
		select = {
			enabled = true,
			backend = { "telescope", "builtin" },
			telescope = require("telescope.themes").get_dropdown({
				layout_config = {
					width = 0.6,
					height = 0.4,
				},
			}),
		},
	},
}
