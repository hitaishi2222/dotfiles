vim.pack.add({
  "https://github.com/MeanderingProgrammer/render-markdown.nvim",
  "https://github.com/selimacerbas/mdkite.nvim",
  "https://github.com/selimacerbas/kitehost.nvim",
})
require("mdkite").setup({
  browser = "helium-browser",
}) -- only mandatory if you want to set custom options

vim.keymap.set(
  "n",
  "<leader>mp",
  "<cmd>MdKite toggle<cr>",
  { silent = true, noremap = true, desc = "[M]arkdown [P]review toggle" }
)
