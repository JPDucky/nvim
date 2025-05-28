return {
	{
		"folke/lazydev.nvim",
		lazy = true,
		enabled = true,
		ft = "lua", -- only load on lua files
		opts = {
			library = {
				"lazy.nvim",
				-- See the configuration section for more details
				-- Load luvit types when the `vim.uv` word is found
				{ path = "${3rd}/luv/library", words = { "vim%.uv" } },
				{ path = "LazyVim", word = { "LazyVim" } },
			},
			integrations = {
				lspconfig = true,
				cmp = true,
				coq = true,
			},
		},
	},
	{ -- optional cmp completion source for require statements and module annotations
		"hrsh7th/nvim-cmp",
		opts = function(_, opts)
			opts.sources = opts.sources or {}
			-- add the lazydev source
			local lazydev_source_present = false
			for _, source in ipairs(opts.sources) do
				if source.name == "lazydev" then
					lazydev_source_present = true
					break
				end
			end
			if not lazydev_source_present then
				table.insert(opts.sources, {
					name = "lazydev",
					group_index = 0,
				})
			end
		end,
	},
	{ -- optional blink completion source for require statements and module annotations
		"saghen/blink.cmp",
		version = "v1.1.1",
		opts = {
			sources = {
				-- add lazydev to your completion providers
				default = { "lazydev", "lsp", "path", "snippets", "buffer" },
				providers = {
					lazydev = {
						name = "LazyDev",
						module = "lazydev.integrations.blink",
						-- make lazydev completions top priority (see `:h blink.cmp`)
						score_offset = 100,
					},
				},
			},
		},
	},
	-- { "folke/neodev.nvim", enabled = false }, -- make sure to uninstall or disable neodev.nvim
}
