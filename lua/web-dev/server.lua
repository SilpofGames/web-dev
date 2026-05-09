local M = {}
local config = require("web-dev").config

function M.serve()
  local dir = vim.fn.getcwd()
  vim.notify("Starting local dev server on port " .. config.port .. "...", vim.log.levels.INFO)
  
  local cmd = string.format("python3 -m http.server %d --directory %s", config.port, vim.fn.shellescape(dir))
  
  vim.cmd("split | terminal " .. cmd)
  vim.cmd("startinsert")
  vim.notify("Server running at http://localhost:" .. config.port, vim.log.levels.INFO)
end

return M
