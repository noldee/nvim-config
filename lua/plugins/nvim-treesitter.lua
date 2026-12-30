return {
	"nvim-treesitter/nvim-treesitter",
	branch = "main",
	build = ":TSUpdate",
	config = function()
		require("nvim-treesitter").setup()

		require("nvim-treesitter").install({
			-- JavaScript / TypeScript / React / Next.js / Express
			"javascript",
			"typescript",
			"tsx",

			-- Astro / Svelte
			"astro",
			"svelte",

			-- Rust / C / C++ / Go
			"rust",
			"c",
			"cpp",
			"go",

			-- Web
			"html",
			"css",
			"json",

			-- Configuración y documentación
			"lua",
			"vim",
			"vimdoc",
			"bash",
			"markdown",
			"markdown_inline",
			"toml",
			"yaml",
		})

		vim.api.nvim_create_autocmd("FileType", {
			pattern = {
				"javascript",
				"javascriptreact",
				"typescript",
				"typescriptreact",
				"astro",
				"svelte",
				"rust",
				"c",
				"cpp",
				"go",
				"html",
				"css",
				"json",
				"lua",
				"vim",
				"vimdoc",
				"sh",
				"markdown",
				"toml",
				"yaml",
			},
			callback = function(args)
				pcall(vim.treesitter.start, args.buf)
			end,
		})
	end,
}
