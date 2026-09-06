---@type LazySpec
local out = {
	"https://github.com/neovim/nvim-lspconfig",
	dependencies = { "saghen/blink.cmp" },
	opts = {
		servers = require("lsp-servers"),
	},
	config = function(_, opts)
		local capabilities = require("blink.cmp").get_lsp_capabilities()
		vim.lsp.config("*", {
			capabilities = capabilities,
		})

		for server, config in pairs(opts.servers) do
			vim.lsp.config(server, config)
			vim.lsp.enable(server)
		end

		vim.api.nvim_set_hl(0, "DiagnosticUnnecessary", {
			italic = true,
			--fg = "#ffffff",
		})
	end,
}

return out
