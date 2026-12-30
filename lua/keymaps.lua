-- =============================================================================
-- LEADER
-- =============================================================================
vim.g.mapleader = " "
vim.g.maplocalleader = " "

local map = vim.keymap.set

-- =============================================================================
-- SAVE
-- =============================================================================
map("n", "<C-s>", "<cmd>w<CR>", { desc = "Save file" })
map("i", "<C-s>", "<Esc><cmd>w<CR>", { desc = "Save file" })

-- =============================================================================
-- FILE EXPLORER (Neo-tree)
-- =============================================================================
map("n", "<C-n>", "<cmd>Neotree toggle<CR>", { desc = "Toggle explorer" })
map("n", "<leader>e", "<cmd>Neotree focus<CR>", { desc = "Focus explorer" })

-- =============================================================================
-- TELESCOPE
-- =============================================================================
map("n", "<leader>ff", "<cmd>Telescope find_files<CR>", { desc = "Find files" })
map("n", "<leader>fw", "<cmd>Telescope live_grep<CR>", { desc = "Find text" })
map("n", "<leader>of", "<cmd>Telescope oldfiles<CR>", { desc = "Recent files" })
map("n", "<leader>fc", "<cmd>Telescope colorscheme<CR>", { desc = "Colorscheme" })
map("n", "<leader>lp", "<cmd>Telescope lsp_document_symbols<CR>", { desc = "Document symbols" })

-- =============================================================================
-- BUFFERS (Barbar)
-- =============================================================================
map("n", "<Tab>", "<cmd>BufferNext<CR>", { desc = "Next buffer" })
map("n", "<S-Tab>", "<cmd>BufferPrevious<CR>", { desc = "Previous buffer" })
map("n", "<leader>x", "<cmd>BufferClose<CR>", { desc = "Close buffer" })

-- =============================================================================
-- WINDOWS
-- =============================================================================
map("n", "<leader>w", "<C-w>w", { desc = "Next window" })
map("n", "<leader>q", "<cmd>close<CR>", { desc = "Close window" })

-- =============================================================================
-- COMMENTS
-- =============================================================================
map("n", "<leader>/", "gcc", { remap = true, desc = "Toggle comment" })

-- =============================================================================
-- TEXT SELECTION
-- =============================================================================
map("n", "<C-a>", "ggVG", { desc = "Select all" })

-- =============================================================================
-- LIVE PREVIEW
-- =============================================================================
local preview_open = false

map("n", "<leader>lv", function()
	if preview_open then
		vim.cmd("LivePreview close")
	else
		vim.cmd("LivePreview start")
	end

	preview_open = not preview_open
end, { desc = "Toggle live preview" })

-- =============================================================================
-- TOGGLETERM
-- =============================================================================
map("n", "<leader>tr", "<cmd>ToggleTerm<CR>", { desc = "Toggle terminal" })
map("n", "<leader>ts", "<cmd>ToggleTerm direction=horizontal<CR>", { desc = "Horizontal terminal" })
map("n", "<leader>tv", "<cmd>ToggleTerm direction=vertical size=88<CR>", { desc = "Vertical terminal" })
map("n", "<leader>tf", "<cmd>ToggleTerm direction=float<CR>", { desc = "Floating terminal" })

map("n", "<leader>t1", "<cmd>1ToggleTerm<CR>", { desc = "Terminal 1" })
map("n", "<leader>t2", "<cmd>2ToggleTerm<CR>", { desc = "Terminal 2" })
map("n", "<leader>t3", "<cmd>3ToggleTerm<CR>", { desc = "Terminal 3" })

-- =============================================================================
-- TERMINAL KEYMAPS
-- =============================================================================
vim.api.nvim_create_autocmd("TermOpen", {
	group = vim.api.nvim_create_augroup("TerminalKeymaps", { clear = true }),
	pattern = "term://*",
	callback = function(args)
		local opts = { buffer = args.buf }

		map("t", "<Esc>", [[<C-\><C-n>]], opts)
		map("t", "jk", [[<C-\><C-n>]], opts)

		map("t", "<C-h>", [[<Cmd>wincmd h<CR>]], opts)
		map("t", "<C-j>", [[<Cmd>wincmd j<CR>]], opts)
		map("t", "<C-k>", [[<Cmd>wincmd k<CR>]], opts)
		map("t", "<C-l>", [[<Cmd>wincmd l<CR>]], opts)
	end,
})
