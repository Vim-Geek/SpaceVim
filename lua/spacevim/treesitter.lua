local M = {}

function M.setup()
  print('treesitter start')
  local treesitter = require('nvim-treesitter')
  local config = require('nvim-treesitter.config')
  local table = require('spacevim.api.data.table')

  local ensureInstalled = vim.g["treesitter_ensure_installed"]

  if ensureInstalled == nil then
    ensureInstalled = {}
  end
  local alreadyInstalled = config.get_installed()
  local parsersToInstall = vim.iter(ensureInstalled)
      :filter(function(parser) return not vim.tbl_contains(alreadyInstalled, parser) end)
      :totable()

  treesitter.install(parsersToInstall)

  treesitter.setup {
    -- Directory to install parsers and queries to (prepended to `runtimepath` to have priority)
    install_dir = vim.fn.stdpath('data') .. '/site'
  }

  vim.treesitter.language.register('markdown', 'mdx')

  vim.api.nvim_create_autocmd('FileType', {
    pattern = alreadyInstalled,
    callback = function()
      -- syntax highlighting, provided by Neovim
      vim.treesitter.start()
      -- folds, provided by Neovim
      vim.wo.foldexpr = 'v:lua.vim.treesitter.foldexpr()'
      vim.wo.foldmethod = 'expr'
      -- indentation, provided by nvim-treesitter
      vim.bo.indentexpr = "v:lua.require'nvim-treesitter'.indentexpr()"
    end,
  })

  -- local config
  local status, local_config = pcall(require, "plugins/nvim-treesitter_local")
end

return M
