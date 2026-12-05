local glo = vim.g
local opt = vim.opt

-- Options
opt.number = true
opt.relativenumber = true
opt.shell = "/bin/bash"
opt.confirm = true
opt.smartindent = true
opt.cursorline = true
opt.signcolumn = "yes"
opt.mouse = "a"
opt.showmode = false
opt.breakindent = true
opt.undofile = true
opt.termguicolors = true
opt.spelllang = { "en" }
opt.autoindent = true
opt.expandtab = true
opt.splitright = true
opt.splitbelow = true
opt.wrap = true
opt.list = true
opt.listchars = { tab = "» ", trail = "·" }
opt.winborder = "rounded"
opt.swapfile = false
opt.autoread = true
opt.fillchars = { eob = " " }
opt.clipboard:append("unnamedplus")
opt.encoding = "utf-8"
opt.iskeyword:append("-")

-- Globals
glo.have_nerd_font = true
-- No plugin here needs the python3 provider, so disable it entirely
glo.loaded_python3_provider = 0
