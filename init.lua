-- =============================================================================
-- CORE
-- =============================================================================
vim.g.loaded_netrw = 1
vim.g.loaded_netrwPlugin = 1

require("keymaps")
require("preferences")
require("config.options")

-- =============================================================================
-- LAZY.NVIM
-- =============================================================================
local lazypath = vim.fn.stdpath("data") .. "/lazy/lazy.nvim"

if not vim.uv.fs_stat(lazypath) then
	local lazyrepo = "https://github.com/folke/lazy.nvim.git"

	local out = vim.fn.system({
		"git",
		"clone",
		"--filter=blob:none",
		"--branch=stable",
		lazyrepo,
		lazypath,
	})

	if vim.v.shell_error ~= 0 then
		vim.api.nvim_echo({
			{ "Failed to clone lazy.nvim:\n", "ErrorMsg" },
			{ out,                            "WarningMsg" },
		}, true, {})
		vim.fn.getchar()
		os.exit(1)
	end
end

vim.opt.rtp:prepend(lazypath)

require("lazy").setup({
	{ import = "plugins" },
})

-- =============================================================================
-- DIAGNOSTICS
-- =============================================================================
vim.diagnostic.config({
	virtual_text = {
		prefix = "●",
		spacing = 4,
		source = "if_many",
	},
	signs = true,
	underline = true,
	update_in_insert = false,
	severity_sort = true,
	float = {
		border = "rounded",
		source = "always",
	},
})

-- =============================================================================
-- LSP INLAY HINTS
-- =============================================================================
vim.api.nvim_create_autocmd("LspAttach", {
	group = vim.api.nvim_create_augroup("LspInlayHints", {
		clear = true,
	}),
	callback = function(args)
		local client = vim.lsp.get_client_by_id(args.data.client_id)

		if client and client:supports_method("textDocument/inlayHint") then
			vim.lsp.inlay_hint.enable(true, {
				bufnr = args.buf,
			})
		end
	end,
})

-- =============================================================================
-- NEOTREE DIRECTORY OPEN
-- =============================================================================
vim.api.nvim_create_autocmd("BufEnter", {
	group = vim.api.nvim_create_augroup("NeoTreeInitOnDir", {
		clear = true,
	}),
	callback = function(args)
		local bufname = vim.api.nvim_buf_get_name(args.buf)

		if bufname == "" then
			return
		end

		local stats = vim.uv.fs_stat(bufname)

		if stats and stats.type == "directory" then
			vim.fn.chdir(bufname)

			vim.schedule(function()
				local ok, neotree = pcall(require, "neo-tree.command")

				if ok then
					neotree.execute({
						action = "show",
						dir = bufname,
					})
				end
			end)
		end
	end,
})
