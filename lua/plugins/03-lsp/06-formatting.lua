return {
    "stevearc/conform.nvim",
    lazy = true,
    event = { "BufWritePre" },
    cmd = { "ConformInfo" },
    keys = {
        {
            "<leader>ff",
            function()
                require("conform").format({ async = true, lsp_format = "fallback" })
            end,
            mode = "n",
            desc = "Format buffer",
        },
        {
            "<leader>F",
            function()
                require("conform").format({ formatters = { "trim_whitespace", "trim_newlines" } })
            end,
            mode = "n",
            desc = "Trim whitespace",
        },
        {
            "<leader>fw",
            function()
                require("conform").format({
                    async = true,
                    lsp_format = "fallback",
                    timeout_ms = 3000,
                })
            end,
            mode = "n",
            desc = "Format with longer timeout",
        },
        {
            "<leader>ff",
            function()
                local conform = require("conform")
                conform.format({
                    async = true,
                    lsp_format = "fallback",
                    range = {
                        start = vim.fn.getpos("'<"),
                        ["end"] = vim.fn.getpos("'>"),
                    },
                })
            end,
            mode = "v",
            desc = "Format selection",
        },
    },
    ---@module 'conform'
    ---@type conform.setupOpts

    opts = {},
    config = function()
        local conform = require("conform")

        -- Define which formatters to use for specific filetypes
        local formatters_by_ft = {
            -- Web development
            javascript = { "prettierd", "prettier", stop_after_first = true },
            typescript = { "prettierd", "prettier", stop_after_first = true },
            javascriptreact = { "prettierd", "prettier", stop_after_first = true },
            typescriptreact = { "prettierd", "prettier", stop_after_first = true },
            vue = { "prettierd", "prettier", stop_after_first = true },
            css = { "prettierd", "prettier", stop_after_first = true },
            scss = { "prettierd", "prettier", stop_after_first = true },
            less = { "prettierd", "prettier", stop_after_first = true },
            html = { "prettierd", "prettier", stop_after_first = true },
            json = { "prettierd", "prettier", "fixjson", stop_after_first = true },
            jsonc = { "prettierd", "prettier", "fixjson", stop_after_first = true },
            yaml = { "prettierd", "prettier", "yamlfmt", stop_after_first = true },
            markdown = { "prettierd", "prettier", "mdformat", stop_after_first = true },

            -- System languages
            c = { "clang_format" },
            cpp = { "clang_format" },
            go = { "gofmt" },
            rust = { "rustfmt" },
            lua = { "stylua" },
            -- zig = { "zigfmt" },

            -- Scripting languages
            python = { "isort", "black", "ruff_format" },
            sh = { "shfmt", "shellcheck", "shellharden" },
            bash = { "shfmt", "shellcheck", "shellharden" },

            -- Data formats and configs
            toml = { "taplo" },
            xml = { "xmlformat" },
            terraform = { "terraform_fmt" },
            sql = { "sql_formatter", "sqlfluff", stop_after_first = true },

            -- Special file handlers
            ["_"] = { "trim_whitespace", "trim_newlines" }, -- Apply to all filetypes
            ["*"] = { "codespell" }, -- Apply to all filetypes as secondary formatter
        }
        -- Define formatter configurations
        local formatters = {
            -- Configure specific formatters with custom options
            stylua = {
                prepend_args = { "--indent-type", "Spaces", "--indent-width", "4" },
            },
            black = {
                prepend_args = { "--line-length", "88" },
            },
            isort = {
                prepend_args = { "--profile", "black" },
            },
            shfmt = {
                prepend_args = { "-i", "2", "-ci" },
            },
            prettier = {
                -- Use project config if available
                prefer_local = "node_modules/.bin",
                -- Fallback options if no config found
                prepend_args = function()
                    return {
                        "--print-width",
                        "100",
                        "--tab-width",
                        "2",
                        "--single-quote",
                        "--trailing-comma",
                        "es5",
                    }
                end,
            },
            prettierd = {
                env = {
                    PRETTIERD_DEFAULT_CONFIG = vim.fn.expand("~/.config/nvim/utils/linter-config/.prettierrc.json"),
                },
            },
            clang_format = {
                prepend_args = { "--style", "{BasedOnStyle: LLVM, IndentWidth: 4}" },
            },
            rustfmt = {
                prepend_args = { "--edition", "2021" },
            },
            ruff_format = {
                prepend_args = { "--select", "E,F,W,I", "--ignore", "E203" },
            },
            shellcheck = {
                prepend_args = { "--shell=bash", "--severity=style", "--format=gcc" },
            },
            codespell = {
                prepend_args = { "--ignore-words", vim.fn.expand("~/.config/nvim/spell/custom-dictionary.txt") },
                -- condition = function(ctx)
                -- 	-- Don't run on minified files, large files, or binary files
                -- 	local filename = ctx.filename or ""
                -- 	return not string.match(ctx.filename, "%.min%.[^.]+$")
                -- 		and ctx.size < 100000
                -- 		and vim.bo.fileformat ~= "dos"
                -- end,
            },
            -- Add other formatter configurations as needed
        }

        -- Setup function with all options
        conform.setup({
            -- Specify formatters based on filetype
            formatters_by_ft = formatters_by_ft,

            -- Configure format-on-save behavior
            format_on_save = function(bufnr)
                -- Don't format on save for large files
                local max_file_size = 100000
                local ok, stats = pcall(vim.loop.fs_stat, vim.api.nvim_buf_get_name(bufnr))
                if ok and stats and stats.size > max_file_size then
                    return
                end

                -- Don't format certain file types
                local exclude_filetypes = { "sql", "text" }
                if vim.tbl_contains(exclude_filetypes, vim.bo[bufnr].filetype) then
                    return
                end

                -- Specify timeouts differently based on formatter characteristics
                local slow_formatters = { "black", "prettier", "clang_format" }
                local ft = vim.bo[bufnr].filetype

                -- Set longer timeouts for known slow formatters
                if vim.tbl_contains(slow_formatters, ft) then
                    return { timeout_ms = 3000, lsp_format = "fallback" }
                end

                -- Default options
                return { timeout_ms = 500, lsp_format = "fallback" }
            end,

            -- Configure formatters
            formatters = formatters,

            -- Notify on format errors
            notify_on_error = true,

            -- Use log file for debugging
            log_level = vim.log.levels.WARN,
        })

        -- Create user commands
        vim.api.nvim_create_user_command("Format", function(args)
            local range = nil
            if args.count ~= -1 then
                local end_line = vim.api.nvim_buf_get_lines(0, args.line2 - 1, args.line2, true)[1]
                range = {
                    start = { args.line1, 0 },
                    ["end"] = { args.line2, end_line:len() },
                }
            end
            require("conform").format({ async = true, lsp_format = "fallback", range = range })
        end, { range = true })

        -- Command to show available formatters for current buffer
        vim.api.nvim_create_user_command("FormattersInfo", function()
            local buf_ft = vim.bo.filetype
            local avail = conform.list_formatters_for_buffer()
            if #avail == 0 then
                vim.notify("No formatters available for " .. buf_ft, vim.log.levels.WARN)
            else
                local msg = "Available formatters for " .. buf_ft .. ":\n"
                for _, formatter in ipairs(avail) do
                    msg = msg .. "- " .. formatter.name
                    if formatter.available then
                        msg = msg .. " (installed)"
                    else
                        msg = msg .. " (not installed)"
                    end
                    msg = msg .. "\n"
                end
                vim.notify(msg, vim.log.levels.INFO)
            end
        end, {})

        -- Automatically install missing formatters when entering a buffer
        local augroup = vim.api.nvim_create_augroup("ConformAutoinstall", { clear = true })
        vim.api.nvim_create_autocmd("FileType", {
            group = augroup,
            callback = function()
                local formatters = conform.list_formatters_for_buffer()
                for _, formatter in ipairs(formatters) do
                    if formatter.available == false and formatter.name ~= "codespell" then
                        -- Auto-install missing formatters (except codespell which requires pip)
                        vim.notify("Installing formatter: " .. formatter.name, vim.log.levels.INFO)
                        vim.cmd("MasonInstall " .. formatter.name)
                    end
                end
            end,
        })
    end,

    init = function()
        -- Set formatexpr globally
        vim.o.formatexpr = "v:lua.require('conform').formatexpr()"

        -- Add auto command for large file detection
        vim.api.nvim_create_autocmd("BufReadPre", {
            callback = function()
                local max_filesize = 100000 -- 100 KB
                local ok, stats = pcall(vim.loop.fs_stat, vim.api.nvim_buf_get_name(0))
                if ok and stats and stats.size > max_filesize then
                    -- Disable formatexpr for large files to avoid performance issues
                    vim.bo.formatexpr = ""
                    -- Also disable other features that might slow things down for large files
                    vim.g.large_file = true
                else
                    vim.g.large_file = false
                end
            end,
        })
    end,
}
