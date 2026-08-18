require("nvchad.configs.lspconfig").defaults()

-- 1. Standard servers that don't need custom settings
local servers = { "cssls", "vtsls", "tailwindcss", "oxlint" }
-- Add this block right below your `local servers = { ... }` line:
vim.lsp.config("oxlint", {
  cmd = { "npx.cmd", "oxlint", "--lsp" },
})
vim.lsp.enable(servers)

-- 2. Configure Basedpyright (Type checking & Intellisense)
vim.lsp.config("basedpyright", {
  settings = {
    basedpyright = {
      analysis = {
        -- Set to "off" if you want Ruff to handle all linting/rules
        -- or leave as "openFilesOnly"/"workspace" if you want dual checking
        typeCheckingMode = "basic",
      },
    },
  },
})
vim.lsp.enable "basedpyright"

-- 3. Configure Ruff (Linter & Native Code Actions)
vim.lsp.config("ruff", {})
vim.lsp.enable "ruff"
-- 4. Configure HTML LSP for TSX/JSX support
-- Add this line to grab NvChad's default capabilities:
local capabilities = require("nvchad.configs.lspconfig").capabilities

vim.lsp.config("html", {
  capabilities = capabilities, -- <-- ADD THIS LINE
  filetypes = { "html", "javascriptreact", "typescriptreact" },
  init_options = {
    configurationSection = { "html", "css", "javascript" },
    embeddedLanguages = {
      css = true,
      javascript = true,
    },
    provideFormatter = false,
  },
})
vim.lsp.enable "html"
