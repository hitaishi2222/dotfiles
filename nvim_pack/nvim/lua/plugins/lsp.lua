vim.pack.add({
  { src = "https://github.com/neovim/nvim-lspconfig" },
})

vim.lsp.offset_encoding = "utf-8"

vim.lsp.config("tinymist", {
  settings = {
    -- exportPdf = "onType",
    formatterMode = "typstyle",
    lint = { enabled = true },
    compileStatus = "enable",
  },
  on_attach = function(client, bufnr)
    vim.keymap.set("n", "<leader>tp", function()
      client:exec_cmd({
        title = "pin",
        command = "tinymist.pinMain",
        arguments = { vim.api.nvim_buf_get_name(0) },
      }, { bufnr = bufnr })
    end, { desc = "[T]inymist [P]in", noremap = true })

    vim.keymap.set("n", "<leader>tu", function()
      client:exec_cmd({
        title = "unpin",
        command = "tinymist.pinMain",
        arguments = { vim.v.null },
      }, { bufnr = bufnr })
    end, { desc = "[T]inymist [U]npin", noremap = true })
  end,
})

vim.lsp.config("harper_ls", {
  settings = {
    ["harper-ls"] = {
      userDictPath = "/home/hiti/Hiti/dict.txt",
      linters = {
        SpellCheck = true,
      },
      codeActions = {
        ForceStable = true,
      },
    },
  },
})

vim.lsp.config("mojo", {
  cmd = { "pixi", "run", "mojo-lsp-server" },
  filetypes = { "mojo" },
  root_markers = { ".git", "pixi.toml" },
})

vim.lsp.config("emmet_language_server", {
  filetypes = {
    "html",
    "css",
    "markdown",
  },

  settings = {
    emmet = {
      showExpandedAbbreviation = "always",
      showAbbreviationSuggestions = true,
      showSuggestionsAsSnippets = true,
    },
  },
})
vim.lsp.config("html", {
  filetypes = {
    "html",
    "css",
    "markdown",
  },
})
vim.lsp.config("tailwindcss", {
  filetypes = {
    "html",
    "css",
    "markdown",
  },
})

vim.lsp.config("badness", {
  cmd = { "badness", "lsp" },
  filetypes = { "tex", "plaintex", "bib" },
  root_markers = { "badness.toml", ".git" },
  init_options = { lineWidth = 80, indentWidth = 2 },
})

vim.lsp.config("ty", {
  settings = {
    ty = {
      diagnosticMode = "workspace",
      experimental = {
        rename = true,
      },
    },
  },
})

vim.lsp.config("lua_ls", {
  settings = {
    Lua = {
      diagnostics = {
        globals = { "Snacks" },
      },
    },
  },
})

vim.lsp.enable({

  --python
  -- "basedpyright",
  -- "pyrefly",
  "ty",
  "ruff",
  -- "pyright",

  -- lua
  "lua_ls",

  -- typst
  "tinymist",

  -- grammar
  "harper_ls",

  -- rust
  "rust_analyzer",

  -- bash
  "bashls",

  -- markdown (check better-one)
  "marksman",

  -- Latex
  -- "texlab",
  "badness",

  -- html,css
  "emmet_language_server",
  "tailwindcss",
  "html",

  -- lean
  "lean3ls",

  --typscript
  "oxlint",
})
