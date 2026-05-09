local M = {}

local _active_maps = {}

function M.apply(cfg, exit_fn)
  local step = cfg.step
  local msg  = { { cfg.indicator.message, "ResizeModeIndicator" } }

  local function map(lhs, cmd)
    vim.keymap.set("n", lhs, function()
      vim.cmd(cmd)
      vim.api.nvim_echo(msg, false, {})
    end, { nowait = true, silent = true, desc = "resize-mode: " .. lhs })
    table.insert(_active_maps, lhs)
  end

  map(cfg.keys.widen,   "vertical resize +" .. step)
  map(cfg.keys.narrow,  "vertical resize -" .. step)
  map(cfg.keys.taller,  "resize +"          .. step)
  map(cfg.keys.shorter, "resize -"          .. step)

  vim.keymap.set("n", "<Esc>", exit_fn, { nowait = true, silent = true, desc = "resize-mode: exit" })
  table.insert(_active_maps, "<Esc>")
end

function M.remove()
  for _, lhs in ipairs(_active_maps) do
    pcall(vim.keymap.del, "n", lhs)
  end
  _active_maps = {}
end

return M
