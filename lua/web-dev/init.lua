local M = {}

M.config = {
  formatter = "prettier",
  linter = "eslint",
  minifier = "esbuild",
  port = 8080,
}

function M.setup(user_config)
  M.config = vim.tbl_deep_extend("force", M.config, user_config or {})
end

return M
