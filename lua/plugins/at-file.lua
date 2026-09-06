local out = {
	"saghen/blink.cmp",
	dependencies = { "benborla/at-file.nvim" },
	opts = {
		sources = {
			default = { "lsp", "path", "snippets", "buffer", "at_file" },
			providers = {
				at_file = {
					name = "AtFile",
					module = "at-file",
					score_offset = 100,
				},
			},
		},
	},
}
--return out
return {}
