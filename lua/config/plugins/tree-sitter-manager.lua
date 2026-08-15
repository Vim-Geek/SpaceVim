--!/usr/bin/lua

local M = {}

function M.setup()
  local manager = require("tree-sitter-manager")
  local table = require("spacevim.api.data.table")

  local ensureInstalled = vim.g["treesitter_ensure_installed"]

  if ensureInstalled == nil then
    ensureInstalled = {}
  end

  manager.setup({
    -- Default Options
    parser_dir = vim.fn.stdpath("data") .. "/site/parser",
    query_dir = vim.fn.stdpath("data") .. "/site/queries",
    assume_installed = {},              -- blacklist languages
    ensure_installed = ensureInstalled, -- parsers to install at startup
    auto_install = false,               -- auto-install when a new filetype is encountered
    noauto_install = {},                -- blacklist from auto_install
    highlight = true,                   -- enable treesitter highlighting (use list to whitelist)
    nohighlight = {},                   -- blacklist from highlight
    languages = {},                     -- override or add new parser sources
    nerdfont = true,                    -- use Nerd Font icons in the manager UI
    border = "rounded",                 -- border style for the TUI window
    min_width = 90,                     -- minimum size of the TUI
    min_height = 40,
  })

  -- local config
  local status, local_config = pcall(require, "plugins/tree-sitter-manager_local")
  if status then
    local_config.setup()
  end
end

return M
