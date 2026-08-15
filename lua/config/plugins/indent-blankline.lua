--!/usr/bin/lua

local M = {}

M.init = false

function M.setup()
  local highlight = {
    "RainbowRed",
    "RainbowYellow",
    "RainbowBlue",
    "RainbowOrange",
    "RainbowGreen",
    "RainbowViolet",
    "RainbowCyan",
  }

  local ibl = require("ibl")
  local config = require("ibl.config")
  local hooks = require("ibl.hooks")

  local opts = {
    indent = {
      highlight = highlight,
      char = "▌",
    },
    scope = {
      show_start = false,
      show_end = false,
      char = "▒",
      exclude = {
        language = { "toml" },
      }
    },
    exclude = {
      filetypes = {
        "lspinfo",
        "packer",
        "checkhealth",
        "help",
        "man",
        "gitcommit",
        "TelescopePrompt",
        "TelescopeResults",
        "calendar",
        "NvimTree",
        "coc-explorer",
        "coc_todolist",
        "coctree",
        "floaterm",
        "fzf",
        "leaderGuide",
        "nerdtree",
        "startify",
        "vimfiler",
        "vista",
        "VimspectorPrompt",
      },
      buftypes = { "terminal", "nofile", "quickfix", "prompt" },
    },
  }

  -- create the highlight groups in the highlight setup hook, so they are reset
  -- every time the colorscheme changes
  hooks.register(hooks.type.HIGHLIGHT_SETUP, function()
    if next(vim.api.nvim_get_hl(0, { name = "RainbowRed" })) == nil then
      vim.api.nvim_set_hl(0, "RainbowRed", { fg = "#E06C75" })
    end
    if next(vim.api.nvim_get_hl(0, { name = "RainbowYellow" })) == nil then
      vim.api.nvim_set_hl(0, "RainbowYellow", { fg = "#E5C07B" })
    end
    if next(vim.api.nvim_get_hl(0, { name = "RainbowBlue" })) == nil then
      vim.api.nvim_set_hl(0, "RainbowBlue", { fg = "#61AFEF" })
    end
    if next(vim.api.nvim_get_hl(0, { name = "RainbowOrange" })) == nil then
      vim.api.nvim_set_hl(0, "RainbowOrange", { fg = "#D19A66" })
    end
    if next(vim.api.nvim_get_hl(0, { name = "RainbowGreen" })) == nil then
      vim.api.nvim_set_hl(0, "RainbowGreen", { fg = "#64E2B7" })
    end
    if next(vim.api.nvim_get_hl(0, { name = "RainbowViolet" })) == nil then
      vim.api.nvim_set_hl(0, "RainbowViolet", { fg = "#C678DD" })
    end
    if next(vim.api.nvim_get_hl(0, { name = "RainbowCyan" })) == nil then
      vim.api.nvim_set_hl(0, "RainbowCyan", { fg = "#56B6C2" })
    end
    vim.api.nvim_set_hl(0, 'IblScope', { fg = "#44DD66" })
  end)

  local group = vim.api.nvim_create_augroup("IBLGroup", { clear = true })

  vim.api.nvim_create_autocmd("ColorScheme", {
    group = group,
    pattern = "*",
    callback = function()
      if ! M.init then
        ibl.setup(opts)
        M.init = true
      end
    end,
  })

  vim.api.nvim_create_autocmd("User", {
    group = group,
    pattern = "EasyMotionPromptBegin",
    callback = function()
      local enabled = config.get_config(-1).enabled
      vim.g.ibl_enabled = enabled
      if enabled then
        ibl.update { enabled = false }
      end
    end,
  })

  vim.api.nvim_create_autocmd("User", {
    group = group,
    pattern = "EasyMotionPromptEnd",
    callback = function()
      if vim.g.ibl_enabled then
        ibl.update { enabled = true }
        vim.g.ibl_enabled = nil
      end
    end,
  })
end

return M
