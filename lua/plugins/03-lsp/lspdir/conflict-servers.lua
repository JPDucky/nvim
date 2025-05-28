local M = {}

M.conflict_servers = {
	ansiblels = {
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
	terraformls = {},
	-- terraform_lsp = {},
	-- sqfluff = {},
	cssmodules_ls = {},
	djlsp = {},
	atlas = {},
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
	docker_compose_language_service = {
		settings = {
			filetypes = { "yaml.docker-compose" },
			root_markers = {
				"docker-compose.yaml",
				"docker-compose.yml",
				"compose.yaml",
				"compose.yml"
			},
		},
	},
}

M.conflict_mappings = {
	ansiblels = "ansible-language-server",
	-- terraform_lsp = "terraform",
	terraformls = "terraform-ls",
	-- sqfluff = "sqruff",
	cssmodules_ls = "cssmodules-language-server",
	djlsp = "django-template-lsp",
	atlas = NO_MASON,
	mojo = NO_MASON,
	bitbake_language_server = "language-server-bitbake",
	blueprint_ls = NO_MASON,
	statix = NO_MASON,
	nixd = NO_MASON,
	please = NO_MASON,
	perlls = NO_MASON,
	sqruff = NO_MASON,
	dockerls = "dockerfile-language-server",
	docker_compose_language_service = "docker-compose-language-service",
}
