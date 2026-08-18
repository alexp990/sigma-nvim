require "nvchad.autocmds"
local autocmd = vim.api.nvim_create_autocmd

autocmd({ "WinEnter", "BufWinEnter" }, {
  pattern = "*",
  callback = function()
    -- Check if it's a floating window
    if vim.api.nvim_win_get_config(0).relative ~= "" then
      -- Defer slightly to ensure the plugin has finished setting up the window
      vim.schedule(function()
        if vim.api.nvim_win_is_valid(0) then
          vim.wo.winblend = 20
        end
      end)
    end
  end,
})
