require "nvchad.autocmds"

-- 1. Close the terminal split cleanly when fish exits normally (exit / Ctrl+d)
vim.api.nvim_create_autocmd("TermClose", {
  pattern = "*",
  callback = function(args)
    if vim.v.event.status == 0 then
      vim.schedule(function()
        if vim.api.nvim_buf_is_valid(args.buf) then
          vim.api.nvim_buf_delete(args.buf, { force = true })
        end
      end)
    end
  end,
})

-- 2. Drop out of Terminal mode automatically when clicking into another window
vim.api.nvim_create_autocmd("WinLeave", {
  callback = function()
    if vim.bo.buftype == "terminal" then
      vim.cmd "stopinsert"
    end
  end,
})
