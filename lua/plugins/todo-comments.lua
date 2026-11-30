return {
	"folke/todo-comments.nvim",
	dependencies = { "nvim-lua/plenary.nvim" },
	opts = {
		signs = true, -- show icons in the signs column
		keywords = {
			FIX = {
				icon = " ", -- icon used for the sign column
				color = "error", -- can be a hex color, or a named color group
				alt = { "FIXME", "BUG", "FIXIT", "ISSUE" },
			},
			TODO = { icon = " ", color = "info" },
			HACK = { icon = " ", color = "warning" },
			WARN = { icon = " ", color = "warning", alt = { "WARNING", "XXX" } },
			PERF = { icon = " ", color = "default", alt = { "OPTIM", "PERFORMANCE", "OPTIMIZE" } },
			NOTE = { icon = " ", color = "hint", alt = { "INFO" } },
		},
		highlight = {
			multiline = true, -- enable multine todo comments
			before = "", -- "fg" or "bg" or empty
			keyword = "wide", -- "fg", "bg", "wide" (wide adds spaces around key)
			after = "fg", -- "fg" or "bg" or empty
			pattern = [[.*<(KEYWORDS)\s*:]], -- pattern used for highlight (vim regex)
			comments_only = true, -- uses treesitter to match keywords inside comments only
		},
	},
}
