return {
	{
		"mason-org/mason.nvim",
		cmd = "Mason",
		opts = {
			ui = {
				icons = {
					package_installed = "✓",
					package_pending = "➜",
					package_uninstalled = "✗",
				},
			},
		},
	},

	{
		"mason-org/mason-lspconfig.nvim",
		dependencies = {
			"mason-org/mason.nvim",
			"neovim/nvim-lspconfig",
		},
		opts = {
			ensure_installed = {
				"lua_ls",
				"clangd",
				"rust_analyzer",
				"gopls",
				"vtsls",
				"tailwindcss",
				"marksman",
				"astro",
				"svelte",
				"html",
				"emmet_language_server",
				"eslint",
				"jsonls",
				"prismals",
			},
			automatic_enable = false,
		},
	},

	{
		"neovim/nvim-lspconfig",
		dependencies = {
			"hrsh7th/cmp-nvim-lsp",
		},
		config = function()
			local capabilities =
			    require("cmp_nvim_lsp").default_capabilities()

			local ts_inlay_hints = {
				includeInlayParameterNameHints = "literals",
				includeInlayFunctionParameterTypeHints = true,
				includeInlayPropertyDeclarationTypeHints = true,
				includeInlayEnumMemberValueHints = true,
			}

			local servers = {
				lua_ls = {
					settings = {
						Lua = {
							runtime = {
								version = "LuaJIT",
							},
							workspace = {
								checkThirdParty = false,
								library = {
									vim.env.VIMRUNTIME,
									vim.fn.expand("~/.config/nvim"),
								},
							},
							diagnostics = {
								globals = { "vim" },
							},
							hint = { enable = true },
							telemetry = { enable = false },
						},
					},
				},

				clangd = {
					cmd = {
						"clangd",
						"--inlay-hints",
						"--header-insertion=iwyu",
					},
				},

				rust_analyzer = {
					settings = {
						["rust-analyzer"] = {
							inlayHints = {
								bindingModeHints = { enable = true },
								closureReturnTypeHints = { enable = "always" },
								parameterHints = { enable = true },
								typeHints = { enable = true },
							},
						},
					},
				},

				gopls = {},

				vtsls = {
					filetypes = {
						"javascript",
						"javascriptreact",
						"typescript",
						"typescriptreact",
					},
					settings = {
						typescript = {
							inlayHints = ts_inlay_hints,
						},
						javascript = {
							inlayHints = ts_inlay_hints,
						},
					},
				},

				tailwindcss = {},
				marksman = {},

				astro = {
					init_options = {
						typescript = {
							tsdk = vim.fn.expand(
								"~/.local/share/nvim/mason/packages/astro-language-server/node_modules/typescript/lib"
							),
						},
					},
				},

				svelte = {},
				html = {},
				eslint = {},
				jsonls = {},
				prismals = {},

				emmet_language_server = {
					filetypes = {
						"html",
						"css",
						"astro",
						"javascript",
						"javascriptreact",
						"typescript",
						"typescriptreact",
						"svelte",
					},
				},
			}

			for server, config in pairs(servers) do
				config.capabilities = capabilities
				vim.lsp.config(server, config)
			end

			vim.lsp.enable(vim.tbl_keys(servers))
		end,
	},
}
