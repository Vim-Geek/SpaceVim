--!/usr/bin/lua

local toml = require("spacevim.api.data.toml")

local M = {}

local function M.get_build_path()
end

for i, value in ipairs(dap.configurations.rust) do
  value.program = function()
    local cmd = ''
    if vim.fn.expand("%:h:t") == "examples" then
      local example_name = vim.fn.expand("%:t:r")
      cmd = 'examples/' .. example_name
      vim.fn.system('RUSTFLAGS=-g cargo build --example=' .. example_name)
    else
      cmd = vim.fn.fnamemodify(vim.uv.cwd(), ':t')
      vim.fn.system('RUSTFLAGS=-g cargo build')
    end
    return vim.fn.input('Path to executable: ', vim.fn.getcwd() .. '/target/debug/' .. cmd, 'file')
  end
end

return M
