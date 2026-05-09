if vim.g.loaded_web_dev == 1 then
  return
end
vim.g.loaded_web_dev = 1

vim.api.nvim_create_user_command("WebInitProject", function() require("web-dev.runner").init_project() end, {})
vim.api.nvim_create_user_command("WebFormat", function() require("web-dev.runner").format() end, {})
vim.api.nvim_create_user_command("WebLint", function() require("web-dev.runner").lint() end, {})
vim.api.nvim_create_user_command("WebMinify", function() require("web-dev.runner").minify() end, {})
vim.api.nvim_create_user_command("WebServe", function() require("web-dev.server").serve() end, {})
