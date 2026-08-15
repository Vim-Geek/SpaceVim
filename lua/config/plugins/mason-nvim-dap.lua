--!/usr/bin/lua

local M = {}

local settings = {
  -- A list of adapters to install if they're not already installed.
  -- This setting has no relation with the `automatic_installation` setting.
  ensure_installed = { 'codelldb' },

  -- NOTE: this is left here for future porting in case needed
  -- Whether adapters that are set up (via dap) should be automatically installed if they're not already installed.
  -- This setting has no relation with the `ensure_installed` setting.
  -- Can either be:
  --   - false: Daps are not automatically installed.
  --   - true: All adapters set up via dap are automatically installed.
  --   - { exclude: string[] }: All adapters set up via mason-nvim-dap, except the ones provided in the list, are automatically installed.
  --       Example: automatic_installation = { exclude = { "python", "delve" } }
  automatic_installation = false,

  -- See below on usage
  handlers = {
    function(config)
      -- all sources with no handler get passed here

      -- Keep original functionality
      require('mason-nvim-dap').default_setup(config)
    end,
    python = function(config)
      config.adapters = {
        type = "executable",
        command = "/usr/bin/python3",
        args = {
          "-m",
          "debugpy.adapter",
        },
      }
      require('mason-nvim-dap').default_setup(config) -- don't forget this!
    end,
    codelldb = function(config)
      -- config.adapters = {
      -- type = "executable",
      -- command = "/usr/bin/python3",
      -- args = {
      -- "-m",
      -- "debugpy.adapter",
      -- },
      -- }
      -- vim.print(config)
      require('mason-nvim-dap').default_setup(config) -- don't forget this!
    end,
  },
}


function M.setup()
  -- NOTE: make sure setup mason at first
  require('config/plugins/mason').setup()
  require('mason-nvim-dap').setup(settings)
end

return M
