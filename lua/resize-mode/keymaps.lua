local M = {}

local _active_maps = {}
local _on_key_ns = nil

local function tc(key)
  return vim.api.nvim_replace_termcodes(key, true, false, true)
end

function M.apply(cfg, exit_fn)
  local buf  = vim.api.nvim_get_current_buf()
  local step = cfg.step

  local function map(lhs, cmd)
    vim.keymap.set("n", lhs, function() vim.cmd(cmd) end, {
      buffer  = buf,
      noremap = true,
      silent  = true,
      nowait  = true,
      desc    = "resize-mode: " .. lhs,
    })
    table.insert(_active_maps, { "n", lhs, buf })
  end

  map(cfg.keys.widen,   "vertical resize +" .. step)
  map(cfg.keys.narrow,  "vertical resize -" .. step)
  map(cfg.keys.taller,  "resize +"          .. step)
  map(cfg.keys.shorter, "resize -"          .. step)

  vim.keymap.set("n", "<Esc>", exit_fn, {
    buffer  = buf,
    noremap = true,
    silent  = true,
    nowait  = true,
    desc    = "resize-mode: exit",
  })
  table.insert(_active_maps, { "n", "<Esc>", buf })
end

function M.remove()
  for _, map in ipairs(_active_maps) do
    pcall(vim.keymap.del, map[1], map[2], { buffer = map[3] })
  end
  _active_maps = {}
end

function M.start_catch_all(resize_keys_set, exit_fn)
  _on_key_ns = vim.api.nvim_create_namespace("resize_mode_catch_all")
  vim.on_key(function(key)
    if key == "" then return end  -- end-of-sequence sentinel, not a real keypress
    if not resize_keys_set[key] then
      vim.schedule(exit_fn)
    end
  end, _on_key_ns)
end

function M.stop_catch_all()
  if _on_key_ns then
    vim.on_key(nil, _on_key_ns)
    _on_key_ns = nil
  end
end

function M.build_resize_keys_set(cfg)
  local set = {}
  for _, key in ipairs({ cfg.keys.widen, cfg.keys.narrow, cfg.keys.taller, cfg.keys.shorter }) do
    set[tc(key)] = true
  end
  set[tc("<Esc>")] = true
  return set
end

return M
