return {
	"stevearc/oil.nvim",
	---@module 'oil'
	---@type oil.SetupOpts
	opts = {
		default_file_explorer = true,
		-- :help oil-columns
		columns = {
			"icon",
			"permissions",
			"size",
			"mtime",
		},

		buf_options = {
			buflisted = false,
			bufhidden = "hide",
		},

		win_options = {
			wrap = false,
			signcolumn = "no",
			cursorcolumn = false,
			foldcolumn = "0",
			spell = false,
			list = false,
			conceallevel = 3,
			concealcursor = "nvic",
		},
		float = {
			padding = 0,
			border = "rounded",

			override = function(conf)
				local h = math.max(10, math.floor(vim.o.lines * 0.3))
				return vim.tbl_extend("force", conf, {
					relative = "editor",
					width = vim.o.columns,
					height = h,
					row = vim.o.lines - h - 2,
					col = 0,
				})
			end,
		},
		view_options = {
			show_hidden = true,
		},
	},
	-- Optional dependencies
	dependencies = { { "nvim-mini/mini.icons", opts = {} } },
	-- dependencies = { "nvim-tree/nvim-web-devicons" }, -- use if you prefer nvim-web-devicons
	-- Lazy loading is not recommended because it is very tricky to make it work correctly in all situations.
	config = function(_, opts)
		require("oil").setup(opts)

		vim.keymap.set("n", "-", function()
			require("oil").open_float()
		end, { desc = "open Oil File Explorer" })
		vim.keymap.set("n", "<leader>-", function()
			require("oil").toggle_float()
		end, { desc = "toggle Oil File Explorer" })
	end,

	lazy = false,
}
