vim.pack.add({
  { src = "https://github.com/stevearc/conform.nvim" },
})

require("conform").setup({
  format_on_save = {
    -- These options will be passed to conform.format()
    timeout_ms = 2000,
    lsp_format = "fallback",
  },

  formatters_by_ft = {
    lua = { "stylua" },
    python = { "ruff_format" },
    markdown = { "prettier" },
    json = { "prettier" },
    yaml = { "prettier" },
    css = { "prettier" },
    rust = { "rustfmt" },
    typst = { "typstyle" },
    typescript = { "oxfmt", "prettier" },
  },
  notify_no_formatters = true,
})

vim.keymap.set("n", "<leader>F", function()
  require("conform").format({ async = true })
end, { desc = "Format buffer" })
