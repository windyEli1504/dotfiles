require("nvchad.configs.lspconfig").defaults()

-- Keep real errors above warnings/hints on the same line
vim.diagnostic.config {
  severity_sort = true,
}

-- C / C++: prevent silent #include insertion, show full signatures, enable clang-tidy
vim.lsp.config("clangd", {
  cmd = {
    "clangd",
    "--background-index",
    "--clang-tidy",
    "--header-insertion=never",
    "--completion-style=bundled",
    "--query-driver=/usr/bin/cc,/usr/bin/c++,/usr/bin/gcc*,/usr/bin/g++*,/usr/bin/*-gcc,/usr/bin/*-g++",
  },
})

-- Python (ty): navigation, hover, and completions only (type-checking diagnostics off)
vim.lsp.config("ty", {
  settings = {
    ty = {
      configuration = {
        rules = {
          all = "ignore",
        },
      },
    },
  },
  handlers = {
    ["textDocument/publishDiagnostics"] = function() end,
  },
})

-- Rust: run clippy instead of plain cargo check and resolve cfg/feature-gated code
vim.lsp.config("rust_analyzer", {
  settings = {
    ["rust-analyzer"] = {
      check = {
        command = "clippy",
      },
      cargo = {
        allFeatures = true,
      },
    },
  },
})

local servers = {
  "html",
  "cssls",
  "lua_ls",
  "clangd",
  "ty",
  "rust_analyzer",
  "taplo",
  "jsonls",
  "yamlls",
  "bashls",
  "marksman",
}
vim.lsp.enable(servers)

-- read :h vim.lsp.config for changing options of lsp servers
