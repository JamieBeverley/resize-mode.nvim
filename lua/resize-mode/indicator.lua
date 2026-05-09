local M = {}

vim.api.nvim_set_hl(0, "ResizeModeIndicator", { link = "ModeMsg", default = true })

function M.show(cfg)
    if cfg.indicator.style == "statusline" then
        vim.wo.statusline = " " .. cfg.indicator.message
        vim.cmd("redrawstatus")
    elseif cfg.indicator.style == "echo" then
        vim.api.nvim_echo({ { cfg.indicator.message, "ResizeModeIndicator" } }, false, {})
    end
end

function M.hide(cfg)
    if cfg.indicator.style == "statusline" then
        vim.wo.statusline = ""
        vim.cmd("redrawstatus")
    elseif cfg.indicator.style == "echo" then
        vim.cmd("echo ''")
    end
end

return M
