local M = {}

vim.api.nvim_set_hl(0, "ResizeModeIndicator", { link = "ModeMsg", default = true })

function M.show(cfg)
  vim.api.nvim_echo({ { cfg.indicator.message, "ResizeModeIndicator" } }, false, {})
end

function M.hide(_cfg)
  vim.cmd('echo ""')
end

return M
