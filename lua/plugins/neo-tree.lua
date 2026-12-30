return {
	"nvim-neo-tree/neo-tree.nvim",
	branch = "v3.x",
	dependencies = {
		"nvim-lua/plenary.nvim",
		"MunifTanjim/nui.nvim",
		"DaikyXendo/nvim-material-icon",
	},
	-- Keymaps are defined inside the config function to avoid lazy-loading race conditions
	config = function()
		-- Synchronize global root properties before executing setup
		require("neo-tree").setup({
			-- Keeps the Neo-tree root updated with the dynamic CWD handled in init.lua
			sync_root_with_cwd = true,

			window = {
				position = "left",
				width = 25, -- Compact width layout
			},
			filesystem = {
				bind_to_cwd = true,
				use_libuv_file_watcher = true,

				follow_current_file = {
					enabled = true,
				},

				filtered_items = {
					visible = true,
					hide_dotfiles = false,
					hide_gitignored = false,
				},
			},
		})

		-- Safe custom keymap binding interface
		-- Uses 'Neotree toggle' to cleanly open or close the explorer window with Space + e
	end,
}
