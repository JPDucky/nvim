return {
	{
		"hrsh7th/nvim-cmp",
		lazy = true,
		enabled = true,
		priority = 100,
		dependencies = {
			"neovim/nvim-lspconfig",
			"hrsh7th/cmp-nvim-lsp",
			"hrsh7th/cmp-buffer",
			"hrsh7th/cmp-path",
			"hrsh7th/cmp-cmdline",
			{
				"L3MON4D3/LuaSnip",
				tag = "v2.3.0",
				run = "make install_jsregexp",
				dependencies = {
					"rafamadriz/friendly-snippets",
					-- ADD CONFIG FOR SNIPPETS HERE --
				},
			},
			"saadparwaiz1/cmp_luasnip",
			{
				"petertriho/cmp-git",
				dependencies = { "hrsh7th/nvim-cmp" },
				opts = {},
				init = function()
					local status_ok, cmp = pcall(require, "cmp")
					if status_ok then
						local sources = cmp.get_config().sources
						if sources then
							table.insert(sources, { name = "git" })
						end
					end
				end,
			},
		},
		config = function()
			local cmp_status_ok, cmp = pcall(require, "cmp")
			if not cmp_status_ok then
				print("Warning: nvim-cmp not available")
				return
			end

			local luasnip_status_ok, luasnip = pcall(require, "luasnip")
			if not luasnip_status_ok then
				print("Warning: luasnip not available")
				return
			end

			-- Load snippets
			pcall(function()
				require("luasnip.loaders.from_vscode").lazy_load()
			end)

			-- Setup luasnip
			pcall(function()
				luasnip.config.setup({})
			end)

			-- Configure cmp
			cmp.setup({
				revision = 1,
				enabled = true,
				snippet = {
					expand = function(args)
						luasnip.lsp_expand(args.body)
					end,
				},
				window = {
					completion = cmp.config.window.bordered(),
					documentation = cmp.config.window.bordered(),
				},
				mapping = cmp.mapping.preset.insert({
					["<C-b>"] = cmp.mapping.scroll_docs(-4),
					["<C-f>"] = cmp.mapping.scroll_docs(4),
					["<C-Space>"] = cmp.mapping.complete(),
					["<C-e>"] = cmp.mapping.abort(),
					["<CR>"] = cmp.mapping.confirm({ select = true }),
					["<Tab>"] = cmp.mapping(function(fallback)
						if cmp.visible() then
							cmp.select_next_item()
						elseif luasnip.expand_or_jumpable() then
							luasnip.expand_or_jump()
						else
							fallback()
						end
					end, { "i", "s" }),
					["<S-Tab>"] = cmp.mapping(function(fallback)
						if cmp.visible() then
							cmp.select_prev_item()
						elseif luasnip.jumpable(-1) then
							luasnip.jump(-1)
						else
							fallback()
						end
					end, { "i", "s" }),
				}),
				sources = cmp.config.sources({
					{ name = "nvim_lsp" },
					{ name = "luasnip" },
				}, {
					{ name = "buffer" },
				}),
			})

			-- Set up gitcommit filetype
			pcall(function()
				cmp.setup.filetype("gitcommit", {
					sources = cmp.config.sources({
						{ name = "git" },
					}, {
						{ name = "buffer" },
					}),
				})
			end)

			-- Set up cmp-git safely
			pcall(function()
				require("cmp_git").setup()
			end)

			-- Set up cmdline completions
			pcall(function()
				cmp.setup.cmdline({ "/", "?" }, {
					mapping = cmp.mapping.preset.cmdline(),
					sources = {
						{ name = "buffer" },
					},
				})
			end)

			pcall(function()
				cmp.setup.cmdline(":", {
					mapping = cmp.mapping.preset.cmdline(),
					sources = cmp.config.sources({
						{ name = "path" },
					}, {
						{ name = "cmdline" },
					}),
					matching = { disallow_symbol_nonprefix_matching = false },
				})
			end)

			-- Set up the global capabilities safely
			-- pcall(function()
			-- 	-- Store capabilities in a global variable that LSP config can access
			-- 	vim.g.cmp_nvim_lsp_capabilities = require("cmp_nvim_lsp").default_capabilities()
			-- end)

			-- No need to set up server capabilities here - do that in lspconfig
		end,
	},
}
