local M = {}
local config = require("web-dev").config

function M.init_project()
  local dir = vim.fn.getcwd()
  
  local index_html = dir .. "/index.html"
  if vim.fn.filereadable(index_html) == 0 then
    vim.fn.writefile({
      "<!DOCTYPE html>",
      "<html lang=\"en\">",
      "<head>",
      "    <meta charset=\"UTF-8\">",
      "    <meta name=\"viewport\" content=\"width=device-width, initial-scale=1.0\">",
      "    <title>Web App</title>",
      "    <link rel=\"stylesheet\" href=\"styles.css\">",
      "</head>",
      "<body>",
      "    <h1>Hello from WebPlugin!</h1>",
      "    <script src=\"script.js\"></script>",
      "</body>",
      "</html>"
    }, index_html)
  end
  
  local styles = dir .. "/styles.css"
  if vim.fn.filereadable(styles) == 0 then
    vim.fn.writefile({
      "body {",
      "    font-family: sans-serif;",
      "    text-align: center;",
      "    margin-top: 50px;",
      "}"
    }, styles)
  end
  
  local script = dir .. "/script.js"
  if vim.fn.filereadable(script) == 0 then
    vim.fn.writefile({
      "console.log('WebPlugin loaded successfully!');"
    }, script)
  end
  
  vim.notify("Vanilla Web Project initialized!", vim.log.levels.INFO)
end

function M.format()
  local file = vim.fn.expand("%:p")
  vim.fn.system(config.formatter .. " --write " .. vim.fn.shellescape(file))
  vim.cmd("edit!")
  vim.notify("Formatted " .. vim.fn.expand("%:t"), vim.log.levels.INFO)
end

function M.lint()
  local file = vim.fn.expand("%:p")
  vim.cmd("split | terminal " .. config.linter .. " " .. vim.fn.shellescape(file))
end

function M.minify()
  local file = vim.fn.expand("%:p")
  local ext = vim.fn.expand("%:e")
  if ext ~= "js" and ext ~= "css" then
    vim.notify("Can only minify .js or .css files", vim.log.levels.ERROR)
    return
  end
  local out = vim.fn.expand("%:p:r") .. ".min." .. ext
  local cmd = string.format("%s %s --minify --outfile=%s", config.minifier, vim.fn.shellescape(file), vim.fn.shellescape(out))
  vim.fn.system(cmd)
  vim.notify("Minified to " .. vim.fn.fnamemodify(out, ":t"), vim.log.levels.INFO)
end

return M
