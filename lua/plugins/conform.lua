return {
	{
		"stevearc/conform.nvim",
		opts = {},
		config = function()
			require("conform").setup({
				formatters_by_ft = {
					lua = { "stylua" },
					go = { "gofmt" },
					typescript = { "prettier" },
					typescriptreact = { "prettier" }, -- TSX
					javascript = { "prettier", stop_after_first = true },
					css = { "prettier" },
					scss = { "prettier" },
				},
				------------ Allow format on Save
				-- format_on_save = {
				--	timeout_ms = 500,
				--	lsp_fallback = true,
				--},
				------------
			})

			vim.keymap.set({ "n", "v" }, "<leader>f", function()
				require("conform").format({ async = true })
			end)
		end,
	},
}
