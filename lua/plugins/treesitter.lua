return {
  {
    "nvim-treesitter/nvim-treesitter",
    lazy = false,
    build = ":TSUpdate",
    config = function()
      require("nvim-treesitter").setup({
        ensure_installed = {
          "go",
          "python",
          "ts_ls",
          "tsx",
          "vue",
          "json",
          "html",
          "css",
          "lua",
        },
        highlight = { enable = true },
        indent = { enable = true },
      })
    end,
  },
}

