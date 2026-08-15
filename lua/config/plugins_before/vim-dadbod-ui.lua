--!/usr/bin/lua

local M = {}

function M.setup()
  vim.g.db_ui_use_nerd_fonts = 1

  vim.api.nvim_create_autocmd({ 'BufEnter', "BufWinEnter" }, {
    pattern = {
      "*"
    },
    callback = function(ev)
      if vim.opt_local.filetype:get() == 'dbout' and vim.opt_local.previewwindow:get() then
        vim.opt_local.wrap = false
      end
    end
    -- command = { "if &previewwindow && &ft == 'dbout' | setlocal nowrap | endif" }
  })
end

return M
