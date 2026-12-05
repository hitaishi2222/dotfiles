-- snacks powers every popup: explorer, all picker keymaps (find/grep/search/LSP),
-- ui_select, notifications, and lazygit. mini.* (lua/plugins/mini.lua) only keeps
-- non-popup editing helpers: ai, pairs, snippets, statusline, starter, ...
vim.pack.add({
  { src = "https://github.com/folke/snacks.nvim" },
})

require("snacks").setup({
  lazygit = {},
  input = {},
  bigfile = {},
  words = {},
  notifier = {}, -- pretty notifications + <leader>n history (replaces mini.notify)
  explorer = { replace_netrw = true },
  picker = {
    ui_select = true,
    sources = {
      explorer = {
        layout = { layout = { position = "right" } },
      },
    },
  },
})

-- Let snacks (and anything else asking nvim-web-devicons) use mini.icons
require("mini.icons").mock_nvim_web_devicons()

local map = vim.keymap.set

-- ui & git
map("n", "<leader>lg", function()
  Snacks.lazygit()
end, { desc = "Lazy git" })

map("n", "<leader>bd", function()
  Snacks.bufdelete()
end, { desc = "Delete Buffer" })

map("n", "<leader>bo", function()
  Snacks.bufdelete.other()
end, { desc = "Delete Other Buffers" })

map("n", "<leader>e", function()
  Snacks.explorer()
end, { desc = "File Explorer" })

-- top pickers
map("n", "<leader><space>", function()
  Snacks.picker.smart()
end, { desc = "Smart Find Files" })

map("n", "<leader>,", function()
  Snacks.picker.buffers()
end, { desc = "Buffers" })

map("n", "<leader>/", function()
  Snacks.picker.grep()
end, { desc = "Grep" })

map("n", "<leader>n", function()
  Snacks.picker.notifications()
end, { desc = "Notification History" })

-- find
-- frecency: snacks keeps its own visit DB, most visited files sort to the top
map("n", "<leader>fv", function()
  Snacks.picker.files({ matcher = { frecency = true, sort_empty = true } })
end, { desc = "Visited Files (frecency)" })

map("n", "<leader>fb", function()
  Snacks.picker.buffers()
end, { desc = "Buffers" })

map("n", "<leader>fc", function()
  Snacks.picker.files({ cwd = vim.fn.stdpath("config"), hidden = true })
end, { desc = "Find Config File" })

map("n", "<leader>ff", function()
  Snacks.picker.files()
end, { desc = "Find Files" })

map("n", "<leader>fg", function()
  Snacks.picker.git_files()
end, { desc = "Find Git Files" })

map("n", "<leader>fp", function()
  Snacks.picker.projects()
end, { desc = "Other Projects (frecency)" })

map("n", "<leader>fr", function()
  Snacks.picker.recent()
end, { desc = "Recent Files" })

-- grep
map("n", "<leader>sg", function()
  Snacks.picker.grep()
end, { desc = "Grep" })

map("n", "<leader>sB", function()
  Snacks.picker.grep_buffers()
end, { desc = "Grep Open Buffers" })

map({ "n", "x" }, "<leader>sw", function()
  Snacks.picker.grep_word()
end, { desc = "Grep word under cursor" })

-- search
map("n", '<leader>s?"', function()
  Snacks.picker.registers()
end, { desc = "Registers" })

map("n", "<leader>s/", function()
  Snacks.picker.search_history()
end, { desc = "Search History" })

map("n", "<leader>sa", function()
  Snacks.picker.files({ hidden = true })
end, { desc = "All Files (hidden)" })

map("n", "<leader>sc", function()
  Snacks.picker.command_history()
end, { desc = "Command History" })

map("n", "<leader>sC", function()
  Snacks.picker.commands()
end, { desc = "Commands" })

map("n", "<leader>sd", function()
  Snacks.picker.diagnostics()
end, { desc = "Diagnostics" })

map("n", "<leader>sh", function()
  Snacks.picker.help()
end, { desc = "Help Pages" })

map("n", "<leader>sH", function()
  Snacks.picker.highlights()
end, { desc = "Highlights" })

map("n", "<leader>sj", function()
  Snacks.picker.jumps()
end, { desc = "Jumps" })

map("n", "<leader>sk", function()
  Snacks.picker.keymaps()
end, { desc = "Keymaps" })

map("n", "<leader>sl", function()
  Snacks.picker.loclist()
end, { desc = "Location List" })

map("n", "<leader>sm", function()
  Snacks.picker.marks()
end, { desc = "Marks" })

map("n", "<leader>sM", function()
  Snacks.picker.man()
end, { desc = "Man Pages" })

map("n", "<leader>sq", function()
  Snacks.picker.qflist()
end, { desc = "Quickfix List" })

map("n", "<leader>sR", function()
  Snacks.picker.resume()
end, { desc = "Resume" })

map("n", "<leader>uC", function()
  Snacks.picker.colorschemes()
end, { desc = "Colorschemes" })

-- icons / LSP symbols
map("n", "<leader>si", function()
  Snacks.picker.icons()
end, { desc = "Search Icons" })

map("n", "<leader>ss", function()
  Snacks.picker.lsp_symbols()
end, { desc = "LSP Document Symbols" })

map("n", "<leader>sS", function()
  Snacks.picker.lsp_workspace_symbols()
end, { desc = "LSP Workspace Symbols" })

-- LSP
map("n", "gd", function()
  Snacks.picker.lsp_definitions()
end, { desc = "Goto Definition" })

map("n", "gr", function()
  Snacks.picker.lsp_references()
end, { nowait = true, desc = "References" })

map("n", "gI", function()
  Snacks.picker.lsp_implementations()
end, { desc = "Goto Implementation" })

map("n", "gy", function()
  Snacks.picker.lsp_type_definitions()
end, { desc = "Goto T[y]pe Definition" })
