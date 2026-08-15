--!/usr/bin/lua

local M = {}

function M.setup()
  require("nvim-surround").setup({
    surrounds = {
      ["F"] = {
        add = function()
          local M = require("nvim-surround.config")
          local result = M.get_input("Enter the function name: ")
          if result then
            return { { "fn " .. result .. "() {" }, { "}" } }
          end
        end,
        find = function()
          local M = require("nvim-surround.config")
          local selection = M.get_selection({
            query = {
              capture = "@call.outer",
              type = "textobjects",
            },
          })

          -- We prioritize TreeSitter-based selections if they exist, otherwise fallback on pattern-based search
          if selection then
            return selection
          end
          return M.get_selection({ pattern = "[^=%s%(%){}]+%b()" })
        end,
        delete = "^(.-%()().-(%))()$",
        change = {
          target = "^.-([%w_]+)()%(.-%)()()$",
          replacement = function()
            local M = require("nvim-surround.config")
            local result = M.get_input("Enter the function name: ")
            if result then
              return { { result }, { "" } }
            end
          end,
        },
      },
    }
  })
end

return M
