vim.pack.add({
  {
    src = "https://github.com/nvim-treesitter/nvim-treesitter",
    version = "main",
  },
})

-- main branch notes:
--   * setup() only accepts `install_dir` (ensure_installed/highlight/indent are
--     master-branch-only and silently ignored)
--   * install() is a no-op for parsers that are already installed
require("nvim-treesitter").install({
  "lua",
  "vim",
  "vimdoc",
  "python",
  "latex",
  "bash",
  "markdown",
  "rust",
  "typst",
  "hyprlang",
})

-- Treesitter highlighting (main branch does not enable it for you;
-- filetypes without a parser/parser-queries are skipped silently)
vim.api.nvim_create_autocmd("FileType", {
  group = vim.api.nvim_create_augroup("treesitter_highlight", { clear = true }),
  callback = function(ev)
    local lang = vim.treesitter.language.get_lang(ev.match)
    if not lang then
      return
    end
    pcall(vim.treesitter.start, ev.buf, lang)
    -- Experimental treesitter indent; remove this line if it fights your
    -- ftplugin indentation (especially markdown/latex).
    vim.bo[ev.buf].indentexpr = "v:lua.require'nvim-treesitter'.indentexpr()"
  end,
})

-- Latex highlight tweaks
vim.cmd([[hi @markup.math guifg=#5D8887 gui=italic]])
vim.cmd([[hi @function.latex guifg=#5D8887 gui=italic]])
vim.cmd([[hi @punctuation.bracket.latex guifg=orange]])
