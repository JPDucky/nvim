return {
    {
        'mason-org/mason.nvim',
        lazy = true,
        enabled = true,
        opts = {
            ui = {
                border = 'rounded',
                icons = {
                    package_installed = '✓',
                    package_pending = '➜',
                    package_uninstalled = '✗',
                },
            },
            PATH = 'prepend',
            log_level = vim.log.levels.INFO,
            max_concurrent_installers = 4,
            registries = {
                'github:mason-org/mason-registry',
            },
            providers = {
                'mason.providers.registry-api',
                'mason.providers.client',
            },
            github = {
                download_url_template = 'https://github.com/%s/releases/download/%s/%s',
            },
            pip = {
                upgrade_pip = false,
                install_args = {},
            },
        },
    },
    {
        'mason-org/mason-lspconfig.nvim',
    },
    {
        'neovim/nvim-lspconfig',
    },

    config = function()
        require('mason-lspconfig').setup {
            ensure_installed = {},
        }
    end,
}
