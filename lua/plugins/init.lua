if vim.g.vscode then
    -- Force enable Tree-sitter highlighting on every buffer
    vim.api.nvim_create_autocmd({ "VimEnter", "BufEnter" }, {
        pattern = "*",
        command = "TSEnable highlight",
    })

    -- Optional: Ensure syntax is off to avoid conflicts
    vim.cmd("syntax off")
    vim.opt.syntax = "off"

    -- plugins to disable for VSCode/Cursor
    return {
        {
            "nvim-lualine/lualine.nvim",
            enabled = false,
        },
        {
            "romgrk/barbar.nvim",
            enabled = false,
        },
        {
            "folke/noice.nvim",
            enabled = false,
        },
        {
            "rcarriga/nvim-notify",
            enabled = false,
        },
        {
            "folke/which-key.nvim",
            enabled = false,
        },
        {
            "nvim-tree/nvim-web-devicons",
            enabled = false,
        },
        {
            "folke/zen-mode.nvim",
            enabled = false,
        },
        {
            "folke/twilight.nvim",
            enabled = false,
        },
        {
            "hrsh7th/nvim-cmp",
            enabled = false,
        },
        {
            "saghen/blink.cmp",
            enabled = false,
        },
        {
            "L3MON4D3/LuaSnip",
            enabled = false,
        },
        {
            "lukas-reineke/indent-blankline.nvim", -- Fixed typo: "inden" -> "indent"
            enabled = false,
        },
    }
else
    -- ordinary Neovim
    return {}
end
