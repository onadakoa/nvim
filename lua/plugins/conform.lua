return {
	"stevearc/conform.nvim",
	opts = {},
	config = function()
		require("conform").setup({
			formatters_by_ft = require("formatters"),
		})

		vim.api.nvim_create_autocmd("BufWritePre", {
			pattern = "*",
			callback = function(args)
				require("conform").format({ bufnr = args.buf })
			end,
		})

		vim.keymap.set("n", "<leader>F", function()
			require("conform").format({ async = true, lsp_fallback = true })
		end, { desc = "format buffer" })
	end,
}
