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
				cssmodules_ls = {},
				css_modules = {},
				superhtml = {},
				-- web frameworks
				svelte = {},
				astro = {},
				djlsp = {},
				mdx_analyzer = {},
				templ = {},
				custom_elements_ls = {},
				-- sql/databases
				sqls = {},
				sqlls = {},
				postgres_lsp = {},
				atlas = {},
				sqruff = {},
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
				terraform_ls = {},
				gh_actions_ls = {},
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
				tflint = {},
				helm_ls = {},
				gitlab_ci_ls = {},
				nginx_language_server = {},
				hyprls = {},
				systemd_ls = {},
				terraform_lsp = {},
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
				blueprint_ls = {},
				-- other
				ast_grep = {},
				lsp_ai = {
					init_options = {
						memory = {
							file_store = {},
						},
						models = {
							model1 = {
								type = "open_ai",
								chat_endpoint = "https://openrouter.ai/api/v1/chat/completions",
								model = "google/gemini-2.5-flash-preview",
								auth_token_env_var_name = "openrouter_api_key",
							},
						},
						chat = {
							{
								trigger = "!c",
								action_display_name = "chat",
								model = "model1",
								parameters = {
									max_context = 4096,
									max_tokens = 1024,
									system = "you are a code assistant chatbot. the user will ask you for assistance coding and you will do you best to answer succinctly and accurately",
								},
							},
							{
								trigger = "!cc",
								action_display_name = "chat with context",
								model = "model1",
								parameters = {
									max_context = 4096,
									max_tokens = 1024,
									system = "you are a code assistant chatbot. the user will ask you for assistance coding and you will do you best to answer succinctly and accurately given the code context:\n\n{context}",
								},
							},
						},
					},
				},
			}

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
						vim.diagnostics.open_float(nil, opts)
					end,
				})
			end

			local on_attach = function(client, bufnr)
				vim.api.nvim_buf_set_option(bufnr, "omnifunc", "v:lua.vim.lsp.omnifunc")
			end

			local ensure_installed = {}
			for server_name, _ in pairs(servers) do
				if type(server_name) == "number" then
					table.insert(ensure_installed, servers[server_name])
				else
					table.insert(ensure_installed, server_name)
				end
			end

			for server_name, server_opts in pairs(servers) do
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

				require("lspconfig")[server_name].setup(opts)
			end
			-- local require
			-- ("mason-lspconfig").setup({
			-- 	ensure_installed = ensure_installed,
			-- })
			--
			-- local require
			-- ("mason-lspconfig").setup_handlers({
			-- 	function(server_name)
			-- 		local opts = {
			-- 			on_attach = on_attach,
			-- 			capabilities = capabilities,
			-- 		}
			-- 		local server_opts = servers[server_name]
			-- 		if type(server_opts) == "table" then
			-- 			opts = vim.tbl_deep_extend("force", opts, server_opts)
			-- 		end
			-- 		require("lspconfig")[server_name].setup(opts)
			-- 	end,
			-- })
		end,
	},
	{
		"williamboman/mason.nvim",
		"williamboman/mason-lspconfig.nvim",
		dependencies = {
			"neovim/nvim-lspconfig",
		},
		build = ":MasonUpdate",
		config = function()
			-- Define the fuzzy matching function
			local function find_mason_match(lsp_name)
				-- Get Mason packages from the registry directory
				local mason_packages = {}

				-- Path to the Mason registry
				local mason_registry_path = vim.fn.stdpath("data") .. "/mason/packages"

				-- Check if the directory exists
				if vim.fn.isdirectory(mason_registry_path) ~= 1 then
					vim.notify("Mason packages directory not found. Make sure Mason is installed.", vim.log.levels.WARN)
					return nil
				end

				-- Read the directory to get package names
				local handle = vim.fn.readdir(mason_registry_path)
				for _, item in ipairs(handle) do
					table.insert(mason_packages, item)
				end

				-- Create temporary file with package names for external tools
				local temp_file = os.tmpname()
				local file = io.open(temp_file, "w")
				if not file then
					vim.notify("Failed to create temporary file", vim.log.levels.ERROR)
					return nil
				end

				for _, name in ipairs(mason_packages) do
					file:write(name .. "\n")
				end
				file:close()

				local result = nil

				-- Try fzf first if available
				if vim.fn.executable("fzf") == 1 then
					local cmd = string.format("cat %s | fzf --filter=%s -1", temp_file, lsp_name)
					local fzf_handle = io.popen(cmd)

					if fzf_handle then
						result = fzf_handle:read("*l")
						fzf_handle:close()
					end
				end

				-- If fzf didn't find a match, try with rg
				if (not result or result == "") and vim.fn.executable("rg") == 1 then
					-- Try exact match
					local cmd = string.format("rg '^%s$' %s", lsp_name, temp_file)
					local rg_handle = io.popen(cmd)

					if rg_handle then
						result = rg_handle:read("*l")
						rg_handle:close()
					end

					-- Try with dashes instead of underscores
					if not result or result == "" then
						local lsp_name_with_dashes = lsp_name:gsub("_", "-")
						cmd = string.format("rg '^%s$' %s", lsp_name_with_dashes, temp_file)
						rg_handle = io.popen(cmd)

						if rg_handle then
							result = rg_handle:read("*l")
							rg_handle:close()
						end
					end

					-- Try fuzzy match if still no result
					if not result or result == "" then
						cmd = string.format("rg -i '%s' %s | head -n 1", lsp_name:gsub("_", "[-_]"), temp_file)
						rg_handle = io.popen(cmd)

						if rg_handle then
							result = rg_handle:read("*l")
							rg_handle:close()
						end
					end
				end

				-- Clean up
				os.remove(temp_file)

				if result and result ~= "" then
					vim.notify("Matched LSP server " .. lsp_name .. " to Mason package " .. result, vim.log.levels.INFO)
					return result
				else
					vim.notify("No match found for " .. lsp_name, vim.log.levels.WARN)
					return nil
				end
			end

			-- Setup Mason with UI options
			require("mason").setup({
				pip = {
					upgrade_pip = true,
				},
				ui = {
					border = "rounded",
					icons = {
						package_installed = "✓",
						package_pending = "➜",
						package_uninstalled = "✗",
					},
				},
			})

			-- Your server definitions (same as above)
			local servers = {
				lua_ls = {
					settings = { Lua = { diagnostics = { globals = { "vim" } } } },
				},
				pyright = {
					settings = { python = { analysis = { typeCheckingMode = "off" } } },
				},
				-- Add more server configurations, or simple strings for defaults
				"tsserver",
				"clangd",
				"rust_analyzer",
			}

			-- Process servers for mason-lspconfig
			local ensure_installed = {}
			for server_name, server_opts in pairs(servers) do
				-- Handle both array-style entries (strings) and table entries
				if type(server_name) == "number" then
					server_name = server_opts -- In this case, server_opts is actually the name
				end

				-- Try to find the Mason equivalent with fuzzy matching
				local mason_name = find_mason_match(server_name)
				if mason_name then
					table.insert(ensure_installed, mason_name)
				end
			end

			-- Setup mason-lspconfig with fuzzy-matched server names
			require("mason-lspconfig").setup({
				ensure_installed = ensure_installed,
			})

			-- Setup handlers to configure servers
			require("mason-lspconfig").setup_handlers({
				function(server_name)
					local opts = {
						on_attach = on_attach,
						capabilities = capabilities,
					}

					-- Apply server-specific settings if they exist
					local server_opts = servers[server_name]
					if type(server_opts) == "table" then
						opts = vim.tbl_deep_extend("force", opts, server_opts)
					end

					-- Setup the server with lspconfig
					require("lspconfig")[server_name].setup(opts)
				end,
			})
		end,
	},
}
