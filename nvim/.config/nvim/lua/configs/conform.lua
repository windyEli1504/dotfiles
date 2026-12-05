local clang_configs = { ".clang-format", "_clang-format" }
local rust_configs = { "rustfmt.toml", ".rustfmt.toml" }
local ruff_configs = { "ruff.toml", ".ruff.toml" }
local stylua_configs = { "stylua.toml", ".stylua.toml" }
local prettier_configs = { ".prettierrc", ".prettierrc.json", ".prettierrc.yaml", ".prettierrc.yml" }

local configs_by_ft = {
  c = clang_configs,
  cpp = clang_configs,
  rust = rust_configs,
  python = ruff_configs,
  lua = stylua_configs,
  json = prettier_configs,
  yaml = prettier_configs,
  markdown = prettier_configs,
}

local options = {
  formatters_by_ft = {
    lua = { "stylua" },
    c = { "clang-format" },
    cpp = { "clang-format" },
    python = { "ruff_format" },
    rust = { "rustfmt" },
    json = { "prettier" },
    yaml = { "prettier" },
    markdown = { "prettier" },
    sh = { "shfmt" },
    fish = { "fish_indent" },
  },

  format_on_save = function(bufnr)
    if vim.bo[bufnr].buftype ~= "" then
      return nil
    end

    local target_configs = configs_by_ft[vim.bo[bufnr].filetype]
    if not target_configs then
      return nil
    end

    local bufname = vim.api.nvim_buf_get_name(bufnr)
    if bufname == "" then
      return nil
    end

    local file_dir = vim.fs.dirname(bufname)
    local project_root = vim.fs.root(bufnr, ".git") or file_dir

    local has_config = vim.fs.find(target_configs, {
      upward = true,
      path = file_dir,
      stop = vim.fs.dirname(project_root),
    })[1]

    if not has_config then
      return nil
    end

    return {
      timeout_ms = 500,
      lsp_fallback = false,
    }
  end,
}

return options
