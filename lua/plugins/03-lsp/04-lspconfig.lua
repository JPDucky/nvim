return {
	{
		"neovim/nvim-lspconfig",
		event = { "BufReadPre", "BufNewFile" },
		dependencies = {
			"hrsh7th/cmp-nvim-lsp",
			"mason-org/mason.nvim",
			"mason-org/mason-lspconfig.nvim",
		},
		config = function(_, _)
			local mason_lspconfig = require("mason-lspconfig")
			local lspconfig = require("lspconfig")

			local capabilities = vim.lsp.protocol.make_client_capabilities()
			capabilities.textDocument.completion.completionItem.snippetSupport = true

			capabilities = require("cmp_nvim_lsp").default_capabilities(capabilities)

			local servers = {
				-- python
				ruff = {
					settings = {
						lint = {
							run = "onsave",
							unfixable = { "f401" },
						},
						organizeimports = false,
					},
					single_file_support = true,
					root_markers = {
						"pyproject.toml",
						"ruff.toml",
						".ruff.toml",
						".git",
						"setup.py",
						"setup.cfg",
						"requirements.txt",
					},
				},
				basedpyright = {
					settings = {
						analysis = {
							autoimportcompletions = true,
							autosearchpaths = true,
							diagnosticmode = "workspace",
							loglevel = "warning",
							typecheckingmode = "basic",
							uselibrarycodefortypes = true,
							inlayhints = {
								variabletypes = true,
								callargumentnames = true,
								functionreturntypes = true,
								generictypes = true,
							},
						},
					},
					filetypes = { "python" },
					root_markers = {
						"pyproject.toml",
						"setup.py",
						"setup.cfg",
						"requirements.txt",
						"pipfile",
						"pyrightconfig.json",
						".git",
					},
				},
				-- js/ts
				ts_ls = {
					init_options = { hostinfo = "neovim" },
					filetypes = {
						"javascript",
						"javascriptreact",
						"javascript.jsx",
						"typescript",
						"typescriptreact",
						"typescript.tsx",
					},
					root_markers = { "tsconfig.json", "jsconfig.json", "package.json", ".git" },
				},
				eslint = {
					settings = {
						codeaction = {
							disablerulecomment = {
								enable = true,
								location = "separateline",
							},
							showdocumentation = {
								enable = true,
							},
						},
						codeactiononsave = {
							enable = false,
							mode = "all",
						},
						experimental = {
							useflatconfig = false,
						},
						format = true,
						nodepath = "",
						onignoredfiles = "off",
						problems = {
							shortentosingleline = false,
						},
						quiet = false,
						rulescustomizations = {},
						run = "ontype",
						useeslintclass = false,
						validate = "on",
						workingdirectory = {
							mode = "location",
						},
					},
				},
				biome = {
					workspace_required = true,
				},
				-- web dev
				tailwindcss = {},
				html = {},
				cssls = {},
				htmx = {},
				superhtml = {},
				-- web frameworks
				svelte = {},
				astro = {},
				-- djlsp = {},
				mdx_analyzer = {},
				templ = {},
				custom_elements_ls = {},
				-- sql/databases
				sqls = {},
				sqlls = {},
				postgres_lsp = {},
				-- atlas = {},
				-- devops/configs
				dockerls = {
					settings = {
						docker = {
							languageserver = {
								formatter = {
									ignoremultilineinstructions = true,
								},
							},
						},
					},
				},
				gh_actions_ls = {},
				tflint = {},
				helm_ls = {},
				gitlab_ci_ls = {},
				nginx_language_server = {},
				hyprls = {},
				systemd_ls = {},
				bitbake_language_server = {},
				-- markup/markdown/documentation
				jsonls = {},
				yamlls = {},
				lemminx = {},
				marksman = {},
				markdown_oxide = {
					root_markers = { ".git", ".obsidian", ".moxide.toml" },
					filetypes = { "markdown" },
				},
				-- other langs
				clangd = {},
				gopls = {},
				zls = {},
				luau_lsp = {},
				mojo = {},
				-- shells
				bashls = {
					settings = {
						bashide = {
							globpattern = vim.env.glob_pattern or "*@(.sh|.inc|.bash|.command|.zsh)",
						},
					},
					filetypes = { "bash", "sh", "zsh" },
					root_markers = { ".git" },
				},
				powershell_es = {},
				perlnavigator = {},
				groovyls = {},
				puppet = {},
				jinja_lsp = {},
				perlls = {},
				awk_ls = {},
				-- build systems
				cmake = {},
				gradle_ls = {},
				please = {},
				autotools_ls = {},
				-- nix-adjacent
				nixd = {},
				nil_ls = {},
				statix = {},
				nickel_ls = {},
				-- graphics/diagrams
				dotls = {},
				-- blueprint_ls = {},
				-- other
				ast_grep = {},
			-- lsp_ai = {
			-- 		init_options = {
			-- 			memory = {
			-- 				file_store = {},
			-- 			},
			-- 			models = {
			-- 				model1 = {
			-- 					type = "open_ai",
			-- 					chat_endpoint = "https://openrouter.ai/api/v1/chat/completions",
			-- 					model = "google/gemini-2.5-flash-preview",
			-- 					auth_token_env_var_name = "openrouter_api_key",
			-- 				},
			-- 			},
			-- 			chat = {
			-- 				{
			-- 					trigger = "!c",
			-- 					action_display_name = "chat",
			-- 					model = "model1",
			-- 					parameters = {
			-- 						max_context = 4096,
			-- 						max_tokens = 1024,
			-- 						system = "you are a code assistant chatbot. the user will ask you for assistance coding and you will do you best to answer succinctly and accurately",
			-- 					},
			-- 				},
			-- 				{
			-- 					trigger = "!cc",
			-- 					action_display_name = "chat with context",
			-- 					model = "model1",
			-- 					parameters = {
			-- 						max_context = 4096,
			-- 						max_tokens = 1024,
			-- 						system = "you are a code assistant chatbot. the user will ask you for assistance coding and you will do you best to answer succinctly and accurately given the code context:\n\n{context}",
			-- 					},
			-- 				},
			-- 			},
			-- 		},
			-- 	},
			}

			local lsp_server_name = {
				ansible_ls = {
					settings = {
						python = {
							interpreterpath = "python",
						},
						ansible = {
							path = "ansible",
						},
						executionenvironment = {
							enabled = false,
						},
						validation = {
							enabled = true,
							lint = {
								enabled = true,
								path = "ansible-lint",
							},
						},
					},
				},
				terraform_ls = {},
				terraform_lsp = {},
				sqruff = {},
				cssmodules_ls = {},
				css_modules = {},
				djlsp = {},
				atlas = {},
			}

			local lspconfig_table = vim.deepcopy(servers)
			-- local mason_ensure_installed = vim.deepcopy(servers)
			local mason_ensure_installed = {}

			for server_name, server_config in pairs(lsp_server_name) do
				lspconfig_table[server_name] = server_config
			end

			local NO_MASON = false

			-- local mason_to_lsp_map = {
			-- 	['ansible-language-server'] = 'ansible_ls',
			-- 	['terraform'] = 'terraform_lsp',
			-- 	['terraform-ls'] = 'terraform_ls',
			-- 	['sqruff'] = 'sqruff',
			-- 	['cssmodules-language-server'] = 'cssmodules',
			-- }
			
			local lsp_to_mason_map = {
				ansible_ls = "ansible-language-server",
				terraform_lsp = "terraform",
				terraform_ls = "terraform-ls",
				sqruff = "sqruff",
				css_modules = "cssmodules-language-server",
				djlsp = "django-template-lsp",
				atlas = NO_MASON,
				mojo = NO_MASON,
				bitbake_language_server = "language-server-bitbake",
				blueprint_ls = NO_MASON,
				statix = NO_MASON,
				nixd = NO_MASON,
				please = NO_MASON,
				perlls = NO_MASON,
			}

			for lsp_name, mason_name in pairs(lspconfig_table) do
				if type(lsp_name) == "string" then
					if lsp_to_mason_map[lsp_name] == NO_MASON then
						print("Skipping Mason for: " .. lsp_name)
					elseif lsp_to_mason_map[lsp_name] then
						table.insert(mason_ensure_installed, lsp_to_mason_map[mason_name])
					else
						table.insert(mason_ensure_installed, lsp_name)
					end
				end
			end



			-- for server_name, server_config in pairs(lsp_server_name) do
			-- 	mason_table[mason_server_name] = server_config
			-- end


			local on_attach = function(client, bufnr)
				vim.api.nvim_buf_set_option(bufnr, "omnifunc", "v:lua.vim.lsp.omnifunc")
			end

			local setup = function()
				vim.diagnostic.config({
					virtual_text = false,
					float = {
						focusable = false,
						style = "minimal",
						border = "rounded",
						source = "always",
						header = "",
						prefix = "",
					},
					signs = true,
					underline = false,
					update_in_insert = true,
					severity_sort = true,
				})

				-- local signs = { Error = "✖ ", Warn = "! ", Hint = "󰌶 ", Info = " " },

				-- for type, icon in pairs(signs) do
				-- 	local hl = 'DiagnosticSign' .. type
				-- 	vim.fn.sign_define(hl, { text = icon, texthl = hl, numhl = hl })
				-- end

				local bufopts = { noremap = true, silent = true }

				-- keymaps
				vim.keymap.set({ "n", "<leader>gD", vim.lsp.buf.declaration, bufopts })
				vim.keymap.set({ "n", "<leader>gd", ":Telescope lsp_definitions<CR>", bufopts })
				vim.keymap.set({ "n", "<leader>gr", ":Telescope lsp_references<CR>", bufopts })
				vim.keymap.set({ "n", "<leader>gi", ":Telescope lsp_implementations<CR>", bufopts })
				vim.keymap.set({ "n", "<leader>gt", ":Telescope lsp_type_definitions<CR>", bufopts })
				vim.keymap.set({ "n", "<leader>K", vim.lsp.buf.hover, bufopts })
				vim.keymap.set({ "n", "<leader>k", vim.lsp.buf.signature_help, bufopts })
				vim.keymap.set({ "n", "<leader>wa", vim.lsp.buf.add_workspace_folder, bufopts })
				vim.keymap.set({ "n", "<leader>wr", vim.lsp.buf.remove_workspace_folder, bufopts })
				vim.keymap.set({
					"n",
					"<leader>wl",
					function()
						print(vim.inspect(vim.lsp.buf.list_workspace_folders()))
					end,
					bufopts,
				})
				vim.keymap.set({ "n", "<leader>rn", vim.lsp.buf.rename, bufopts })
				vim.keymap.set({ "n", "<leader>ca", vim.lsp.buf.code_action, bufopts })
				vim.api.nvim_create_autocmd("CursorHold", {
					callback = function()
						local opts = {
							focusable = false,
							close_events = { "BufLeave", "CursorMoved", "InsertEnter" },
							border = "rounded",
							source = "always",
							prefix = " ",
							scope = "cursor",
						}
						vim.diagnostic.open_float(nil, opts)
					end,
				})
			end

			require('neoconf').setup({
				plugins = {
					lspconfig = {
						enabled = true
					},
				},
			})


			-- local ensure_installed = {}

			require('mason').setup({
				ui = {
					border = "rounded",
					icons = {
						package_installed = "✓",
						package_pending = "➜",
						package_uninstalled = "✗",
					},
				},
			})

			require('mason-lspconfig').setup({
				ensure_installed = mason_ensure_installed
			})

			for server_name, server_opts in pairs(lspconfig_table) do
				local opts = {
					on_attach = on_attach,
					capabilities = capabilities,
				}

				if type(server_name) == "number" then
					server_name = server_opts
					server_opts = {}
				end

				if type(server_opts) == "table" then
					opts = vim.tbl_deep_extend("force", opts, server_opts)
				end

				require('lspconfig')[server_name].setup(opts)
			end

			-- require("mason-lspconfig").setup_handlers({
			-- 	function(server_name)
			-- 		local opts = {
			-- 			on_attach = on_attach,
			-- 			capabilities = capabilities,
			-- 		}
			-- 		local lsp_name = mason_to_lsp_map[server_name] or server_name
			-- 		local server_opts = lspconfig_table[lsp_name]
			-- 		if type(server_opts) == "table" then
			-- 			opts = vim.tbl_deep_extend("force", opts, server_opts)
			-- 		end
			-- 		require("lspconfig")[server_name].setup(opts)
			-- 	end,
			-- })
		end,
	}
}
