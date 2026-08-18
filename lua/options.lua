require "nvchad.options"

-- add yours here!

vim.opt.number = true
vim.opt.relativenumber = true
vim.opt.autochdir = true
vim.opt.clipboard = "unnamedplus"

-- local o = vim.o
-- o.cursorlineopt ='both' -- to enable cursorline!
-- add yours here!

if vim.g.neovide then
  -- Sets the font. change "JetBrainsMono" if you installed a different Nerd Font
  vim.o.guifont = "JetBrainsMono Nerd Font:h12"
end

vim.opt.shell = "C:/msys64/usr/bin/bash.exe"
vim.opt.shellcmdflag = "-c"
vim.opt.shellquote = ""
vim.opt.shellxquote = ""

-- Tell NvChad's terminal plugin to launch bash as a login/interactive shell
local present, nvterm = pcall(require, "nvterm")
if present then
  nvterm.setup {
    terminals = {
      shell = "C:/msys64/usr/bin/bash.exe --login -i",
    },
  }
end

if vim.g.neovide then
  vim.api.nvim_create_autocmd({ "VimEnter" }, {
    pattern = "*",
    callback = function()
      -- Change this path to whatever default directory you want!
      -- Note: Use forward slashes (/) instead of backslashes
      vim.cmd "cd C:/Users/a_pavlov23/Documents/CodingProjects/"
    end,
  })
end
