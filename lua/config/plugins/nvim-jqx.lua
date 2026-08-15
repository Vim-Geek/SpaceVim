--!/usr/bin/lua

local M = {}

function M.setup()
  local jqx = require("nvim-jqx.config")

  jqx.geometry.width = 0.5
  jqx.geometry.height = 0.4
  jqx.geometry.wrap = true
  jqx.geometry.border = "rounded"

  jqx.query_key = "X"     -- keypress to query jq on keys
  jqx.sort = false        -- show the json keys as they appear instead of sorting them alphabetically
  jqx.show_legend = true  -- show key queried as first line in the jqx floating window
  jqx.use_quickfix = true -- if you prefer the location list
  jqx.close_window_key = "<ESC>"

  local jqx = vim.api.nvim_create_augroup("Jqx", {})
  vim.api.nvim_clear_autocmds({ group = jqx })
  vim.api.nvim_create_autocmd({ "BufWinEnter", "BufEnter" }, {
    pattern = { "*.json", "*.yaml" },
    desc = "preview json and yaml files on open",
    group = jqx,
    callback = function()
      vim.cmd.JqxList()
      vim.cmd("wincmd p")
    end,
  })
end

return M
