vim.pack.add({
  "https://github.com/saghen/blink.lib",
  "https://github.com/saghen/blink.cmp",
  "https://github.com/rafamadriz/friendly-snippets",
})
local cmp = require("blink.cmp")
cmp.build():pwait()
cmp.setup({
  -- expand/jump/completion snippets through mini.snippets (see lua/plugins/mini.lua)
  snippets = { preset = "mini_snippets" },
})

-- require("blink.cmp").setup({
--   fuzzy = { implementation = "prefer_rust" },
-- })
