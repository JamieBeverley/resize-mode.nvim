local M = {}

M.defaults = {
  toggle_key = "<leader>r",
  keys = {
    widen   = ">",
    narrow  = "<lt>",
    taller  = "+",
    shorter = "-",
  },
  step = 1,
  indicator = {
    style   = "echo",
    message = "-- RESIZE --",
  },
}

function M.resolve(opts)
  return vim.tbl_deep_extend("force", vim.deepcopy(M.defaults), opts or {})
end

return M
