return {
  {
    "stevearc/conform.nvim",
    event = "BufWritePre", -- uncomment for format on save
    opts = require "configs.conform",
  },

  -- These are some examples, uncomment them if you want to see them work!
  {
    "neovim/nvim-lspconfig",
    config = function()
      require "configs.lspconfig"
    end,
  },

  -- test new blink
  -- { import = "nvchad.blink.lazyspec" },

  {
    "nvim-treesitter/nvim-treesitter",
    opts = {
      ensure_installed = {
        "vim",
        "lua",
        "vimdoc",
        "html",
        "css",
        "c",
        "cpp",
        "cmake",
        "make",
        "python",
        "rust",
        "toml",
        "json",
        "yaml",
        "kdl",
        "bash",
        "fish",
        "markdown",
        "markdown_inline",
      },
    },
  },

  {
    "nvim-tree/nvim-tree.lua",
    opts = {
      filters = {
        git_ignored = false, -- Show gitignored artifacts dimmed instead of hiding them
        custom = { "^.git$" },
      },
      update_focused_file = {
        enable = true, -- Keep tree selection synced with your active buffer
      },
      diagnostics = {
        enable = true,
        show_on_dirs = true, -- Bubble active LSP errors/warnings up to parent folders
      },
      renderer = {
        highlight_git = "name", -- Color filenames/folders by Git status
        indent_markers = {
          enable = true, -- Show vertical tree guide lines
        },
      },
    },
  },

  {
    "MeanderingProgrammer/render-markdown.nvim",
    ft = { "markdown" },
    dependencies = { "nvim-treesitter/nvim-treesitter" },
    opts = {},
  },

  {
    "williamboman/mason.nvim",
    opts = function(_, opts)
      opts.ensure_installed = vim.list_extend(opts.ensure_installed or {}, {
        -- LSP servers
        "html-lsp",
        "css-lsp",
        "lua-language-server",
        "clangd",
        "ty",
        "rust-analyzer",
        "taplo",
        "json-lsp",
        "yaml-language-server",
        "bash-language-server",
        "marksman",

        -- Formatters
        "stylua",
        "clang-format",
        "ruff",
        "prettier",
        "shfmt",
      })
    end,
  },
}
