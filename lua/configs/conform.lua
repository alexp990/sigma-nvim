local options = {
  formatters_by_ft = {
    lua = { "stylua" },

    -- This matches the official guide exactly but follows NvChad's options format
    python = { "ruff_format" },

    -- css = { "prettier" },
    -- html = { "prettier" },
  },

  -- NvChad needs this block to automate the save routine
  format_after_save = {
    timeout_ms = 5000, -- Raised to 2000ms to ensure Windows processes catch up
    lsp_fallback = true,
  },
}

return options
