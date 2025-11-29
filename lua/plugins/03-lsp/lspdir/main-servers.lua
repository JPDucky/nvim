local M = {}

M.servers = {
    ruff = {
        settings = {
            lint = {
                run = 'onsave',
                unfixable = { 'f401' },
            },
            organizeimports = false,
        },
        single_file_support = true,
        root_markers = {
            'pyproject.toml',
            'ruff.toml',
            '.ruff.toml',
            '.git',
            'setup.py',
            'setup.cfg',
            'requirements.txt',
        },
    },
    basedpyright = {
        settings = {
            analysis = {
                autoimportcompletions = true,
                autosearchpaths = true,
                diagnosticmode = 'workspace',
                loglevel = 'warning',
                typecheckingmode = 'basic',
                uselibrarycodefortypes = true,
                inlayhints = {
                    variabletypes = true,
                    callargumentnames = true,
                    functionreturntypes = true,
                    generictypes = true,
                },
            },
        },
        filetypes = { 'python' },
        root_markers = {
            'pyproject.toml',
            'setup.py',
            'setup.cfg',
            'requirements.txt',
            'pipfile',
            'pyrightconfig.json',
            '.git',
        },
    },
    -- js/ts
    ts_ls = {
        init_options = { hostinfo = 'neovim' },
        filetypes = {
            'javascript',
            'javascriptreact',
            'javascript.jsx',
            'typescript',
            'typescriptreact',
            'typescript.tsx',
        },
        root_markers = { 'tsconfig.json', 'jsconfig.json', 'package.json', '.git' },
    },
    eslint = {
        settings = {
            codeaction = {
                disablerulecomment = {
                    enable = true,
                    location = 'separateline',
                },
                showdocumentation = {
                    enable = true,
                },
            },
            codeactiononsave = {
                enable = false,
                mode = 'all',
            },
            experimental = {
                useflatconfig = false,
            },
            format = true,
            nodepath = '',
            onignoredfiles = 'off',
            problems = {
                shortentosingleline = false,
            },
            quiet = false,
            rulescustomizations = {},
            run = 'ontype',
            useeslintclass = false,
            validate = 'on',
            workingdirectory = {
                mode = 'location',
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
    -- sqls = {},
    sqlls = {},
    postgres_lsp = {},
    -- atlas = {},
    -- devops/configs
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
    yamlls = {
        settings = {
            yaml = {
                schemas = {
                    ['https://json.schemastore.org/github-workflow.json'] = '/.github/workflows/*',
                },
            },
            redhat = {
                telemetry = {
                    enabled = false,
                },
            },
        },
        filetypes = {
            'yaml',
            'yaml.gitlab',
        },
        root_markers = {
            '.git',
        },
    },
    lemminx = {},
    marksman = {},
    markdown_oxide = {
        root_markers = { '.git', '.obsidian', '.moxide.toml' },
        filetypes = { 'markdown' },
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
                globpattern = vim.env.glob_pattern or '*@(.sh|.inc|.bash|.command|.zsh)',
            },
        },
        filetypes = { 'bash', 'sh', 'zsh' },
        root_markers = { '.git' },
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
}

return M
