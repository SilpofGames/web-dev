# web-dev.nvim

A Neovim plugin for Web development (HTML, CSS, JavaScript). Serve, format, lint and minify web projects.

## Install with silzy.nvim

```lua
use { "SilpofGames/web-dev.nvim",
  config = function()
    require("web-dev").setup({ port = 3000 })
  end,
}
use { "neovim/nvim-lspconfig",
  config = function()
    local lsp = require("lspconfig")
    lsp.html.setup({})
    lsp.cssls.setup({})
    lsp.ts_ls.setup({})
  end,
}
```

## Commands

| Command | Description |
|---------|-------------|
| `:WebInitProject` | Create `index.html`, `styles.css`, `script.js` |
| `:WebServe` | Start a local dev server on `localhost:3000` |
| `:WebFormat` | Format the current file with `prettier` |
| `:WebLint` | Lint with `eslint` |
| `:WebMinify` | Minify `.js` or `.css` with `esbuild` |

## Config options

```lua
require("web-dev").setup({
  formatter = "prettier",
  linter    = "eslint",
  minifier  = "esbuild",
  port      = 8080,
})
```

## Requirements

- Node.js for LSP servers (`npm install -g vscode-langservers-extracted typescript typescript-language-server`)
- `prettier`, `eslint`, `esbuild` for formatting/linting/minifying
