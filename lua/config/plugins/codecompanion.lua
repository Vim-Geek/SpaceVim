--!/usr/bin/lua

local M = {}

function M.setup()
  local codecompanion = require("codecompanion")

  codecompanion.setup({
    opts = {
      log_level = "DEBUG"
    }
  })
end

return M
