return {
	{
		'jay-babu/mason-null-ls.nvim',
		event = { 'BufReadPre', 'BufNewFile' },
		lazy = true,
		dependencies = {
			'mason-org/mason.nvim',
			'nvimtools/none-ls.nvim',
		},
		config = function()
		end,
	},
	{
		'nvimtools/none-ls.nvim',
		lazy = true,
		config = function()
			local mason = require('mason')
			local null_ls = require('null-ls')
			local mason_null_ls = require('mason-null-ls')

			mason.setup()


			local builtins_list = {}

			builtins_list.code_actions = {
				'gitrebase',
				'gitsigns',
				'proselint',
				'refactoring',
				'statix',
				'textlint',
				'ts_node_action',
			}
			
			builtins_list.completion = {
				'luasnip',
				'nvim_snippets',
				'spell',
				'tags',

			}
			
			builtins_list.diagnostics = {
				'actionlint',
				'ansiblelint',
				'buf',
				'cfn_lint',
				'checkmake',
				'clazy',
				'cmake_lint',
				'codespell',
				'commitlint',
				'cppcheck',
				'deadnix',
				'djlint',
				'dotenv_linter',
				-- 'editorconfig_checker',
				'gccdiag',
				'gitlint',
				'hadolint',
				'markdownlint',
				'markuplint',
				-- 'mdl',
				'mlint',
				'mypy',
				'npm_groovy_lint',
				'opentofu_validate',
				'perlimports',
				'proselint',
				'protolint',
				'puppet_lint',
				'pydoclint',
				'pylint',
				'qmllint',
				'rpmspec',
				'rstcheck',
				'saltlint',
				'selene',
				'semgrep',
				'spectral',
				'sqlfluff',
				-- 'sqruff',
				'statix',
				'stylelint',
				-- 'stylint',
				'terraform_validate',
				'terragrunt_validate',
				-- 'textidote',
				'textlint',
				'tfsec',
				'tidy',
				'todo_comments',
				'trail_space',
				'trivy',
				'vacuum',
				-- 'vale',
				-- 'write_good',
				'yamllint',
				'zsh',
			}

		    builtins_list.formatting = {
				'alejandra',
				'astyle',
				'atlas_fmt',
				'black',
				--'blackd',
				'buf',
				'cbfmt',
				'clang_format',
				'cmake_format',
				'codespell',
				'djhtml',
				'djlint',
				'gersemi',
				'gofmt',
				'goimports',
				'hclfmt',
				'htmlbeautifier',
				'isort',
				--'isortd',
				'markdownlint',
				'mdformat',
				'nginx_beautifier',
				'nixfmt',
				'nixpkgs_fmt',
				'nix_flake_fmt',
				'npm_groovy_lint',
				'ocdc',
				'opentofu_fmt',
				'packer',
				'pg_format',
				'prettier',
				--'prettierd',
				'protolint',
				'puppet_lint',
				-- 'pyink',
				'qmlformat',
				'remark',
				'rustywind',
				'shellharden',
				'shfmt',
				'sqlfluff',
				-- 'sqlfmt',
				-- 'sqlformat',
				-- 'sql_formatter',
				-- 'sqruff',
				'stylelint',
				'styler',
				'stylua',
				'terraform_fmt',
				'terragrunt_fmt',
				'textlint',
				'tidy',
				'treefmt',
				'uncrustify',
				-- 'usort',
				'xmllint',
				-- 'yamlfix',
				'yamlfmt',
				-- 'yapf',
			}

			builtins_list.hover = {
				'dictionary',
				'printenv',
			}

			local sources = {}

			for method, _ in pairs(builtins_list) do
				for _, type in pairs(_) do
					table.insert(sources, null_ls.builtins[method][type])
				end
			end

			null_ls.setup({
				sources = sources
			})

			local gitsigns = null_ls.builtins.code_actions.gitsigns.with({
				config = {
					filter_actions = function(title)
						return title:lower():match("blame") == nil -- filter out blame actions
					end,
				},
			})

			mason_null_ls.setup({
				ensure_installed = nil,-- { "stylua", "jq" },
				-- methods = {
				-- 	diagnostics = true,
				-- 	formatting = true,
				-- 	code_actions = true,
				-- 	completion = true,
				-- 	hover = true,
				-- },
				automatic_installation = true,
				handlers = nil,
			})
		end,
		dependencies = { 'nvim-lua/plenary.nvim' },
	}
}
