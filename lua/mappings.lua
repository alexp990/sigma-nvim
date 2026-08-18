require "nvchad.mappings"

local map = vim.keymap.set
local nomap = vim.keymap.del

nomap("n", "<C-n>")
nomap("n", "<leader>e")

map("n", ";", ":", { desc = "CMD enter command mode" })
map("i", "jk", "<ESC>")
map("n", "<leader>cp", "<cmd>CccPick<cr>", { desc = "Color Picker" })
-- Close any open tree instance first, then open the clean sidebar
map("n", "<leader>ee", function()
  vim.cmd "Neotree close"
  vim.cmd "Neotree toggle position=left"
end, { desc = "Toggle NeoTree Sidebar" })

-- Close any open tree instance first, then cleanly launch the float
map("n", "<leader>ef", function()
  vim.cmd "Neotree close"
  vim.cmd "Neotree float"
end, { desc = "Toggle NeoTree Floating" })
-- map({ "n", "i", "v" }, "<C-s>", "<cmd> w <cr>")

map({ "n", "i" }, "<leader>k", function()
  vim.lsp.buf.signature_help()
end, { desc = "LSP Show Function Inputs" })

map("n", "<leader>gc", function()
  local config_path = vim.fn.stdpath "config"
  vim.cmd("cd " .. config_path)

  -- Check if neo-tree is loaded, then switch its root directory
  if package.loaded["neo-tree"] then
    vim.cmd("Neotree dir=" .. config_path)
  end

  print "Switched workspace to Nvim config!"
end, { desc = "Go to Nvim config folder" })

map("n", "<leader>gh", function()
  local target_path = "C:/Users/a_pavlov23/Documents/CodingProjects/"
  vim.cmd("cd " .. target_path)

  -- Check if neo-tree is loaded, then switch its root directory
  if package.loaded["neo-tree"] then
    vim.cmd("Neotree dir=" .. target_path)
  end

  print "Switched workspace to Coding Projects!"
end, { desc = "Go to Coding Projects folder" })
