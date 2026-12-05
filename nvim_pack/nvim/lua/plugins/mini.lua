-- mini.* = non-popup editing helpers only (ai, pairs, snippets, statusline, starter, ...).
-- Every popup (pickers, LSP/navigation pickers, notification history) is snacks.picker
-- see lua/plugins/snacks.lua for all popup keymaps.
vim.pack.add({
  { src = "https://github.com/nvim-mini/mini.nvim", version = "main" },
})

require("mini.deps").setup({})
require("mini.ai").setup({})
require("mini.icons").setup({})
-- mini.snippets has no snippets by default: load our global.json everywhere and
-- `snippets/<lang>.json` (config + friendly-snippets, loaded by blink.lua)
local gen_loader = require("mini.snippets").gen_loader
require("mini.snippets").setup({
  -- blink uses `config.expand.insert` (see blink.lua preset "mini_snippets").
  -- Pass empty markers so empty tabstops are invisible (defaults are "•" and "∎").
  expand = {
    insert = function(snippet)
      MiniSnippets.default_insert(snippet, { empty_tabstop = "", empty_tabstop_final = "" })
    end,
  },
  snippets = {
    gen_loader.from_file(vim.fn.stdpath("config") .. "/snippets/global.json"),
    gen_loader.from_lang(),
  },
})
require("mini.cmdline").setup({})
require("mini.starter").setup({})
require("mini.surround").setup({})
require("mini.bracketed").setup({})
require("mini.git").setup({})
require("mini.tabline").setup({})
require("mini.indentscope").setup({})
require("mini.cursorword").setup({})
require("mini.basics").setup({ mappings = { windows = true } })
require("mini.pairs").setup({
  mappings = {
    ["$"] = { action = "open", pair = "$$", neigh_pattern = "[^\\]." },
  },
})
require("mini.statusline").setup({
  use_icons = true,
  content = {
    active = function()
      local mode, mode_hl = MiniStatusline.section_mode({ trunc_width = 120 })
      local lsp = MiniStatusline.section_lsp({ trunc_width = 75 })
      local filename = MiniStatusline.section_filename({ trunc_width = 140 })
      local fileinfo = MiniStatusline.section_fileinfo({ trunc_width = 120 })
      local location = MiniStatusline.section_location({ trunc_width = 200 })
      local search = MiniStatusline.section_searchcount({ trunc_width = 75 })
      return MiniStatusline.combine_groups({
        { hl = mode_hl, strings = { mode } },
        { hl = "MiniStatuslineDevinfo" },
        "%<", -- Mark general truncate point
        "%=", -- End left alignment
        { hl = "MiniStatuslineFileinfo", strings = { fileinfo } },
      })
    end,
  },
})

-- -- Later
-- require("mini.completion").setup({
--   delay = { completion = 10, info = 100, signature = 50 },
--   lsp_completion = {
--     source_func = "omnifunc",
--   },
-- })
-- vim.lsp.config("*", { capabilities = MiniCompletion.get_lsp_capabilities() })
--
-- local imap_expr = function(lhs, rhs)
--   vim.keymap.set("i", lhs, rhs, { expr = true })
-- end
-- imap_expr("<Tab>", [[pumvisible() ? "\<C-n>" : "\<Tab>"]])
-- imap_expr("<S-Tab>", [[pumvisible() ? "\<C-p>" : "\<S-Tab>"]])
