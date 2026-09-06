vim.o.winborder = "rounded"

-- go to
vim.keymap.set("n", "<leader>gd", vim.lsp.buf.definition, { desc = "go to definition" })
vim.keymap.set("n", "<leader>gD", vim.lsp.buf.declaration, { desc = "go to declaration" })
vim.keymap.set("n", "<leader>gi", vim.lsp.buf.implementation, { desc = "go to implementation" })
vim.keymap.set("n", "<leader>gt", vim.lsp.buf.type_definition, { desc = "go to type definition" })

vim.keymap.set("n", "<leader>gr", vim.lsp.buf.references, { desc = "show references" })

vim.keymap.set("i", "<C-k>", vim.lsp.buf.signature_help, { desc = "show signature" })

-- actions
vim.keymap.set({ "n", "v" }, "<leader>la", vim.lsp.buf.code_action, { desc = "code action" })
vim.keymap.set("n", "<leader>lr", vim.lsp.buf.rename, { desc = "rename" })
--diagnostics
vim.keymap.set("n", "<leader>e", vim.diagnostic.open_float, { desc = "float diagnostics" })
vim.keymap.set("n", "<leader>E", vim.diagnostic.setloclist, { desc = "diagnostics list" })

-- 'q' to exit
vim.api.nvim_create_autocmd("FileType", {
	pattern = {
		"qf",
		"help",
		"man",
		"checkhealth",
		"lspinfo",
		"notify",
	},
	callback = function(ev)
		vim.bo[ev.buf].buflisted = false
		vim.keymap.set("n", "q", "<cmd>close<cr>", {
			silent = true,
			nowait = true,
			buf = ev.buf,
		})
	end,
})
