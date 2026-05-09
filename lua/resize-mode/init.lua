local M = {}

local config    = require("resize-mode.config")
local keymaps   = require("resize-mode.keymaps")
local indicator = require("resize-mode.indicator")

local _cfg      = nil
local _active   = false
local _orig_win = nil
local _prev_toggle_key = nil

local function count_normal_wins()
  local count = 0
  for _, win in ipairs(vim.api.nvim_tabpage_list_wins(0)) do
    if vim.api.nvim_win_get_config(win).relative == "" then
      count = count + 1
    end
  end
  return count
end

function M.setup(opts)
  if _prev_toggle_key then
    pcall(vim.keymap.del, "n", _prev_toggle_key)
  end
  _cfg = config.resolve(opts)
  _prev_toggle_key = _cfg.toggle_key
  vim.keymap.set("n", _cfg.toggle_key, M.toggle, {
    noremap = true,
    silent  = true,
    desc    = "Toggle resize mode",
  })
end

function M.is_active()
  return _active
end

function M.enter()
  if _active then return end

  if vim.api.nvim_get_mode().mode ~= "n" then
    vim.notify("resize-mode: can only enter from Normal mode", vim.log.levels.WARN)
    return
  end

  if count_normal_wins() < 2 then
    vim.notify("resize-mode: only one window open", vim.log.levels.INFO)
    return
  end

  _active   = true
  _orig_win = vim.api.nvim_get_current_win()

  local resize_keys_set = keymaps.build_resize_keys_set(_cfg)

  keymaps.apply(_cfg, M.exit)
  keymaps.start_catch_all(resize_keys_set, M.exit)
  indicator.show(_cfg)

  vim.api.nvim_create_autocmd({ "WinLeave", "WinClosed", "BufLeave" }, {
    group    = vim.api.nvim_create_augroup("ResizeModeExit", { clear = true }),
    once     = true,
    callback = function() vim.schedule(M.exit) end,
  })
end

function M.exit()
  if not _active then return end
  _active   = false
  _orig_win = nil

  keymaps.remove()
  keymaps.stop_catch_all()
  indicator.hide(_cfg)

  pcall(vim.api.nvim_del_augroup_by_name, "ResizeModeExit")
end

function M.toggle()
  if _active then M.exit() else M.enter() end
end

return M
