---@type LazySpec
local out = {
	"nvim-mini/mini.nvim",
	version = false,
	priority = 1,
	opts = {},
	config = function(_, _)
		--mininvim setup
		require("mini.cursorword").setup({})
		local mc = require("mini.clue")
		mc.setup(
			-- No need to copy this inside `setup()`. Will be used automatically.
			{
				-- Array of extra clues to show
				clues = {
					mc.gen_clues.builtin_completion(),
					mc.gen_clues.g(),
					mc.gen_clues.marks(),
					mc.gen_clues.registers(),
					mc.gen_clues.windows(),
					mc.gen_clues.z(),
				},

				-- Array of opt-in triggers which start custom key query process.
				-- **Needs to have something in order to show clues**.
				triggers = {
					-- Leader
					{ mode = "n", keys = "<Leader>" },
					{ mode = "x", keys = "<Leader>" },

					-- g (gd, gr, gg, ...)
					{ mode = "n", keys = "g" },
					{ mode = "x", keys = "g" },

					-- Neovim 0.11 LSP defaults (grr, gra, grn, gri, ...)
					{ mode = "n", keys = "gr" },

					-- Marks
					{ mode = "n", keys = "'" },
					{ mode = "n", keys = "`" },
					{ mode = "x", keys = "'" },
					{ mode = "x", keys = "`" },

					-- Registers
					{ mode = "n", keys = '"' },
					{ mode = "x", keys = '"' },
					{ mode = "i", keys = "<C-r>" },
					{ mode = "c", keys = "<C-r>" },

					-- Windows
					{ mode = "n", keys = "<C-w>" },

					-- folds / spell / etc
					{ mode = "n", keys = "z" },
					{ mode = "x", keys = "z" },

					-- built-in insert completion
					{ mode = "i", keys = "<C-x>" },
				},

				-- Clue window settings
				window = {
					-- Floating window config
					config = {},

					-- Delay before showing clue window
					delay = 500,

					-- Keys to scroll inside the clue window
					scroll_down = "<C-j>",
					scroll_up = "<C-k>",
				},
			}
		)
		require("mini.tabline").setup({
			show_icons = true,
			format = nil,
			tabpage_section = "left",
		})

		require("mini.statusline").setup({
			use_icons = true,
		})
	end,
}

return out
