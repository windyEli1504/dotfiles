require "nvchad.mappings"

-- add yours here

local map = vim.keymap.set

map("n", ";", ":", { desc = "CMD enter command mode" })
map("i", "jk", "<ESC>")

-- map({ "n", "i", "v" }, "<C-s>", "<cmd> w <cr>")

-- Gitsigns
map("n", "]c", "<cmd>Gitsigns next_hunk<cr>", { desc = "Next Git hunk" })
map("n", "[c", "<cmd>Gitsigns prev_hunk<cr>", { desc = "Previous Git hunk" })
map("n", "<leader>hp", "<cmd>Gitsigns preview_hunk<cr>", { desc = "Preview Git hunk" })
map("n", "<leader>hr", "<cmd>Gitsigns reset_hunk<cr>", { desc = "Reset Git hunk" })
map("n", "<leader>hb", "<cmd>Gitsigns blame_line<cr>", { desc = "Blame current line" })

-- Diagnostics
map("n", "gl", vim.diagnostic.open_float, { desc = "Line diagnostics" })
map("n", "<leader>fd", "<cmd>Telescope diagnostics<cr>", { desc = "Workspace diagnostics" })

-- For render-markdown.nvim (in-buffer toggle)
map("n", "<leader>mp", "<cmd>RenderMarkdown toggle<cr>", { desc = "Toggle Markdown render" })
