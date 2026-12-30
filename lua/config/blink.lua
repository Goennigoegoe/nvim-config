return {
	snippets = { preset = "luasnip" },
	cmdline = { enabled = true },
	appearance = { nerd_font_variant = "normal" },
	fuzzy = { implementation = "prefer_rust" },
	sources = { default = { "lsp", "snippets", "buffer", "path" } },

	keymap = {
		preset = "default",
		["<CR>"] = { "accept", "fallback" },
		["<Tab>"] = { "select_next", "snippet_forward", "fallback" },
		["<S-Tab>"] = { "select_prev", "snippet_backward", "fallback" },
		["<Up>"] = false,
		["<Down>"] = false,
	},

	completion = {
		documentation = {
			auto_show = true,
			auto_show_delay_ms = 200,
			window = { border = "single" },
		},

		-- menu = require("blink").menu,
	},

	menu = {
		auto_show = true,

		draw = {
			columns = {
				{ "label", "label_description", gap = 1 },
				{ "kind_icon", "kind" }
			},
		}
	},
}
