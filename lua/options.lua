vim.g.mapleader = " "
vim.g.maplocalleader = "\\"
vim.o.number = true
vim.o.keywordprg = ""
vim.o.tabstop = 2
vim.o.clipboard = "unnamedplus"

vim.o.ignorecase = true
vim.o.smartcase = true

vim.o.autoindent = true

vim.o.smarttab = true
vim.o.expandtab = true
vim.o.shiftwidth = 2

vim.o.scrolloff = 5
-- vim.o.list = true

vim.o.cursorline = true

function _G.test()
	return string.upper(vim.api.nvim_get_mode().mode)
end

-- vim.o.statusline = "%y %F %h %= %(%c:%l %p%%%) [%{v:lua.test()}]"

vim.keymap.set("n", "<Esc>", function()
	vim.cmd.noh()
end)

vim.keymap.set("n", "<Tab>", "<cmd>:bnext<CR>")
vim.keymap.set("n", "<S-Tab>", "<cmd>:bprev<CR>")

vim.keymap.set("n", "<leader>c", function()
	vim.api.nvim_buf_delete(0, {})
end)

vim.filetype.add({
	filename = {
		["compose.yaml"] = "yaml.docker-compose",
		["compose.yml"] = "yaml.docker-compose",
		["docker-compose.yaml"] = "yaml.docker-compose",
		["docker-compose.yml"] = "yaml.docker-compose",
	},
})

-- COMMENTS
vim.keymap.set("n", "<C-/>", "gcc", { remap = true, desc = "Toggle comment" })
vim.keymap.set("v", "<C-/>", "gc", { remap = true, desc = "Toggle comment" })
