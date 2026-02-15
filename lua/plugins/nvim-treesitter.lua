return {
	--For better highlighting

	"nvim-treesitter/nvim-treesitter",
    lazy = false,
	build = ":TSUpdate",
	event = { "BufReadPre", "BufNewFile" },

	dependencies = {
		"nvim-treesitter/nvim-treesitter-textobjects",
	},

	config = function()
		local treesitter = require("nvim-treesitter.config")

		-- configure treesitter
		treesitter.setup({ -- enable syntax highlighting
			highlight = {
				enable = true,
			},
			-- enable indentation
			indent = { enable = true },

			ensure_installed = {
				"json",
				"c",
				"cpp",
				"python",
				"markdown",
				"markdown_inline",
				"javascript",
				"typescript",
				"tsx",
				"yaml",
				"html",
				"css",
				"bash",
				"lua",
				"vim",
                "latex",
                "utftex",
                "latex2text",
                "bash",
			},
            auto_install = true,
			-- incremental_selection = {
				-- enable = true,
				-- keymaps = {
					-- init_selection = "<C-space>",
					-- node_incremental = "<C-space>",
					-- scope_incremental = false,
					-- node_decremental = "<bs>",
				-- },
			-- },
		})
	end,
}
