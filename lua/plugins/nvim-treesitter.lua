---@type LazySpec
return {
	"nvim-treesitter/nvim-treesitter",
	branch = "main",
	lazy = false,
	build = ":TSUpdate",
	config = function()
		require("nvim-treesitter").setup({
			install_dir = vim.fn.stdpath("data") .. "/site",
		})

		vim.api.nvim_create_autocmd("FileType", {
			pattern = { "*" },
			callback = function(args)
				pcall(vim.treesitter.start, args.buf)

				-- Hybrid indent: Treesitter by default, native indent scripts as fallback.
				local ok, parser = pcall(vim.treesitter.get_parser, args.buf)
				if not ok or not parser then
					return
				end
				local qok, query = pcall(vim.treesitter.query.get, parser:lang(), "indents")
				if qok and query then
					vim.bo[args.buf].indentexpr = "v:lua.require'nvim-treesitter'.indentexpr()"
				end
			end,
		})
	end,
}
