local main_servers = require('plugins.03-lsp.lspdir.main-servers')
local server_conf = main_servers.servers

return {
	{
		"neovim/nvim-lspconfig",
		event = { "BufReadPre", "BufNewFile" },
		lazy = true,
		-- enabled = false,
		dependencies = {
			"hrsh7th/cmp-nvim-lsp",
			"mason-org/mason.nvim",
			"mason-org/mason-lspconfig.nvim",
		},
		config = function(_, _)
			local lspconfig = require("lspconfig")

			local capabilities = vim.lsp.protocol.make_client_capabilities()
			capabilities.textDocument.completion.completionItem.snippetSupport = true
			capabilities = require("cmp_nvim_lsp").default_capabilities(capabilities)

			vim.lsp.config('ruff', {
				init_options = {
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
				}
			})
			vim.lsp.enable('ruff')

			vim.lsp.config('basedpyright', {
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
			})
			vim.lsp.enable('basedpyright')

			vim.lsp.config('bitbake_language_server', {})
			vim.lsp.enable('bitbake_language_server')

			vim.lsp.config('systemd_ls', {})
			vim.lsp.enable('systemd_ls')

			vim.lsp.config('hyprls', {})
			vim.lsp.enable('hyprls')

			vim.lsp.config('nginx_language_server', {})
			vim.lsp.enable('nginx_language_server')

			vim.lsp.config('gitlab_ci_ls', {})
			vim.lsp.enable('gitlab_ci_ls')

			vim.lsp.config('helm_ls', {
				workspace = {
					didChangeWatchedFiles = {
						dynamicRegistration = true
					}
				}
			})
			vim.lsp.enable('helm_ls')

			vim.lsp.config('tflint', {})
			vim.lsp.enable('tflint')

			vim.lsp.config('gh_actions_ls', {
				workspace = {
					didchangeWorkspaceFolders = {
						dynamicRegistration = true
					}
				}
			})
			vim.lsp.enable('gh_actions_ls')

			vim.lsp.config('postgres_lsp', {})
			vim.lsp.enable('postgres_lsp')

			vim.lsp.config('sqlls', {})
			vim.lsp.enable('sqlls')

			vim.lsp.config('templ', {})
			vim.lsp.enable('templ')

			vim.lsp.config('mdx_analyzer', {
				filetypes = { "mdx" },
				init_options = {
					typescript = {}
				},
				root_markers = {
					"package.json"
				},
				settings = {},
			})
			vim.lsp.enable('mdx_analyzer')

			vim.lsp.config('astro', {
				filetypes = {
					"astro"
				},
				init_options = {
					typescript = {}
				},
				root_markers = {
					"package.json",
					"tsconfig.json",
					"jsconfig.json",
					".git"
				}
			})
			vim.lsp.enable('astro')

			-- vim.lsp.config('atlas', {})
			-- vim.lsp.enable('atlas')

			vim.lsp.config('svelte', {
				filetypes = { "svelte" },
				root_markers = {
					"package.json",
					".git",
				}
			})
			vim.lsp.enable('svelte')

			vim.lsp.config('superhtml', {
				filetypes = {
					"superhtml",
					"html",
				},
			})
			vim.lsp.enable('superhtml')

			vim.lsp.config('htmx', {
				filetypes = {
					"aspnetcorerazor", 
					"astro", 
					"astro-markdown", 
					"blade", 
					"clojure", 
					"django-html", 
					"htmldjango", 
					"edge", 
					"eelixir", 
					"elixir", 
					"ejs", 
					"erb", 
					"eruby", 
					"gohtml", 
					"gohtmltmpl", 
					"haml", 
					"handlebars", 
					"hbs", 
					"html", 
					"htmlangular", 
					"html-eex", 
					"heex", 
					"jade", 
					"leaf", 
					"liquid", 
					"markdown", 
					"mdx", 
					"mustache", 
					"njk", 
					"nunjucks", 
					"php", 
					"razor", 
					"slim", 
					"twig", 
					"javascript", 
					"javascriptreact", 
					"reason", 
					"rescript", 
					"typescript", 
					"typescriptreact", 
					"vue", 
					"svelte", 
					"templ" 
				},
				root_markers = {
					".git"
				}
			})
			vim.lsp.enable('htmx')

			vim.lsp.config('cssls', {
				filetypes = {
					"css",
					"scss",
					"less"
				},
				init_options = {
					provideFormatter = true,
				},
				root_markers = {
					"package.json",
					".git"
				},
				settings = {
					css = {
						validate = true,
					},
					less = {
						validate = true,
					},
					scss = {
						validate = true
					}
				},
				capabilities = capabilities,
			})
			vim.lsp.enable('cssls')

			vim.lsp.config('html', {
				capabilities = capabilities,
				filetypes = {
					"html",
					"templ",
				},
				init_options = {
					configurationSection = {
						"html",
						"css",
						"javascript",
					},
					embeddedLanguages = {
						css = true,
						javascript = true,
					},
					provideFormatter = true,
				},
				root_markers = {
					"package.json",
					".git",
				},
				settings = {},
			})
			vim.lsp.enable('html')

			vim.lsp.config('tailwindcss', {
				filetypes = {
					"aspnetcorerazor", 
					"astro", 
					"astro-markdown", 
					"blade", 
					"clojure", 
					"django-html", 
					"htmldjango", 
					"edge", 
					"eelixir", 
					"elixir", 
					"ejs", 
					"erb", 
					"eruby", 
					"gohtml", 
					"gohtmltmpl", 
					"haml", 
					"handlebars", 
					"hbs", 
					"html", 
					"htmlangular", 
					"html-eex", 
					"heex", 
					"jade", 
					"leaf", 
					"liquid", 
					"markdown", 
					"mdx", 
					"mustache", 
					"njk", 
					"nunjucks", 
					"php", 
					"razor", 
					"slim", 
					"twig", 
					"css", 
					"less", 
					"postcss", 
					"sass", 
					"scss", 
					"stylus", 
					"sugarss", 
					"javascript", 
					"javascriptreact", 
					"reason", 
					"rescript", 
					"typescript", 
					"typescriptreact", 
					"vue", 
					"svelte", 
					"templ"
				}
			})
			vim.lsp.enable('tailwindcss')

			vim.lsp.config('biome', {})
			vim.lsp.enable('biome')

			vim.lsp.config('eslint', {})
			vim.lsp.enable('eslint')

			vim.lsp.config('ast_grep', {})
			vim.lsp.enable('ast_grep')

			vim.lsp.config('dotls', {})
			vim.lsp.enable('dotls')

			vim.lsp.config('nickel_ls', {})
			vim.lsp.enable('nickel_ls')

			vim.lsp.config('statix', {})
			vim.lsp.enable('statix')

			vim.lsp.config('nil_ls', {})
			vim.lsp.enable('nil_ls')

			vim.lsp.config('nixd', {})
			vim.lsp.enable('nixd')

			vim.lsp.config('autotools_ls', {})
			vim.lsp.enable('autotools_ls')

			vim.lsp.config('please', {})
			vim.lsp.enable('please')

			vim.lsp.config('gradle_ls', {})
			vim.lsp.enable('gradle_ls')

			vim.lsp.config('cmake', {})
			vim.lsp.enable('cmake')

			vim.lsp.config('awk_ls', {})
			vim.lsp.enable('awk_ls')

			vim.lsp.config('perlls', {})
			vim.lsp.enable('perlls')

			vim.lsp.config('jinja_lsp', {})
			vim.lsp.enable('jinja_lsp')

			vim.lsp.config('puppet', {})
			vim.lsp.enable('puppet')

			vim.lsp.config('groovyls', {})
			vim.lsp.enable('groovyls')

			vim.lsp.config('ts_ls', {})
			vim.lsp.enable('ts_ls')

			vim.lsp.config('powershell_es', {})
			vim.lsp.enable('powershell_es')

			vim.lsp.config('bashls', {})
			vim.lsp.enable('bashls')

			vim.lsp.config('jsonls', {})
			vim.lsp.enable('jsonls')

			vim.lsp.config('mojo', {})
			vim.lsp.enable('mojo')

			vim.lsp.config('zls', {})
			vim.lsp.enable('zls')

			vim.lsp.config('gopls', {})
			vim.lsp.enable('gopls')

			vim.lsp.config('clangd', {})
			vim.lsp.enable('clangd')

			vim.lsp.config('markdown_oxide', {})
			vim.lsp.enable('markdown_oxide')

			vim.lsp.config('perlnavigator', {})
			vim.lsp.enable('perlnavigator')

			-- vim.lsp.config('luau_lsp', {})
			-- vim.lsp.enable('luau_lsp')

			vim.lsp.config('marksman', {})
			vim.lsp.enable('marksman')

			vim.lsp.config('lemminx', {})
			vim.lsp.enable('lemminx')

			vim.lsp.config('yamlls', {})
			vim.lsp.enable('yamlls')

			vim.lsp.config('emmylua_ls', {})
			vim.lsp.enable('emmylua_ls')


			vim.lsp.config('lua_ls', {
				on_init = function(client)
					if client.workspace_folders then
						local path = client.workspace_folders[1].name
						if 
							path ~= vim.fn.stdpath('config')
							and (vim.uv.fs.fs_stat(path .. '/.luarc.json') or vim.uv.fs_stat(path .. '/.luarc.jsonc'))
							then
								return
							end
						end


						client.config.settings.Lua = vim.tbl_deep_extend('force', client.config.settings.Lua, {
							runtime = {
								-- Tell the language server which version of Lua you're using (most
								-- likely LuaJIT in the case of Neovim)
								version = 'LuaJIT',
								-- Tell the language server how to find Lua modules same way as Neovim
								-- (see `:h lua-module-load`)
								path = {
									'lua/?.lua',
									'lua/?/init.lua',
								},
							},
							-- Make the server aware of Neovim runtime files
							workspace = {
								checkThirdParty = false,
								library = {
									vim.env.VIMRUNTIME
									-- Depending on the usage, you might want to add additional paths
									-- here.
									-- '${3rd}/luv/library'
									-- '${3rd}/busted/library'
								}
								-- Or pull in all of 'runtimepath'.
								-- NOTE: this is a lot slower and will cause issues when working on
								-- your own configuration.
								-- See https://github.com/neovim/nvim-lspconfig/issues/3189
								-- library = {
									--   vim.api.nvim_get_runtime_file('', true),
									-- }
								}
							})
						end,
						settings = {
							Lua = {}
						}
					})
					vim.lsp.enable('lua-ls')

					-- vim.lsp.config('stylua3p_ls')
					-- vim.lsp.enable('stylua3p_ls')




				end,
			},
		}
