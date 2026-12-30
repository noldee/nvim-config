return {
	"nvim-telescope/telescope.nvim",
	dependencies = {
		"nvim-lua/plenary.nvim",
	},
	config = function()
		require("telescope").setup({
			defaults = {
				file_ignore_patterns = {
					"^%.git/",
					"node_modules/",
					"%.next/",
					"dist/",
					"build/",
				},
				layout_config = {
					horizontal = {
						preview_cutoff = 0,
					},
				},
			},
			pickers = {
				colorscheme = {
					enable_preview = true,
				},
				find_files = {
					hidden = true,
				},
				live_grep = {
					additional_args = function()
						return {
							"--hidden",
							"--glob=!**/.git/**",
							"--glob=!**/node_modules/**",
							"--glob=!**/.next/**",
							"--glob=!**/dist/**",
							"--glob=!**/build/**",
						}
					end,
				},
			},
		})
	end,
}
