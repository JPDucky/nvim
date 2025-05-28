return {
	"max397574/better-escape.nvim",
	config = function()
		-- lua, default settings
		require("better_escape").setup {
			timeout = vim.o.timeoutlen, -- after `timeout` passes, you can press the escape key and the plugin will ignore it
			default_mappings = true, -- setting this to false removes all the default mappings
			mappings = {
				-- i for insert
				i = {
					j = {
						j = "<Esc>",
					},
					k = {
						k = "<Esc>",
					},
				},
				c = {
					j = {
						j = "<Esc>",
					},
					k = {
						k = "<Esc>",
					},
				},
				t = {
					j = {
						j = "<Esc>",
					},
					k = {
						k = "<Esc>",
					},
				},
				-- v = {
				-- 	j = {
				-- 		j = "<Esc>",
				-- 	},
				-- 	k = {
				-- 		k = "<Esc>",
				-- 	},
				-- },
				s = {
					j = {
						j = "<Esc>",
					},
					k = {
						k = "<Esc>",
					},
				},
			},
		}
	end,
}
