---@type LazySpec
return {
  "nvim-treesitter/nvim-treesitter",
--TODO: RETURN TO MAIN
  lazy = false,
  build = ":TSUpdate",
  config = function()
		require("nvim-treesitter").setup {
			install_dir = vim.fn.stdpath('data') .. "/site"
		}

		vim.api.nvim_create_autocmd('FileType', {
  		pattern = { '*' },
  		callback = function()
				pcall(vim.treesitter.start)

				--vim.wo[0][0].foldexpr = 'v:lua.vim.treesitter.foldexpr()'
				--vim.wo[0][0].foldmethod = 'expr'

				vim.bo.indentexpr = "v:lua.require'nvim-treesitter'.indentexpr()"
			end,
		})
  end,
}
