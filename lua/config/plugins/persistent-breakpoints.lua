--!/usr/bin/lua

local M = {}

function M.setup()
  local pb = require('persistent-breakpoints')
  local pb_api = require('persistent-breakpoints.api')

  local settings = {
    save_dir = vim.fn.stdpath('data') .. '/nvim_checkpoints',
    -- when to load the breakpoints? "BufReadPost" is recommanded.
    load_breakpoints_event = { "BufReadPost" },
    -- record the performance of different function. run :lua require('persistent-breakpoints.api').print_perf_data() to see the result.
    perf_record = false,
    -- perform callback when loading a persisted breakpoint
    --- @param opts DAPBreakpointOptions options used to create the breakpoint ({condition, logMessage, hitCondition})
    --- @param buf_id integer the buffer the breakpoint was set on
    --- @param line integer the line the breakpoint was set on
    on_load_breakpoint = nil,
    -- set this to true if the breakpoints are not loaded when you are using a session-like plugin.
    always_reload = false,
  }

  pb.setup(settings)

  vim.keymap.set("n", "<F5>", function() pb_api.toggle_breakpoint() end)
  vim.keymap.set("n", "<F6>", function() pb_api.set_conditional_breakpoint() end)
  vim.keymap.set("n", "<F7>", function() pb_api.set_log_point() end)
end

return M
