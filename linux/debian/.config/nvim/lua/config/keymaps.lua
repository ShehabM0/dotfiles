-- Keymaps are automatically loaded on the VeryLazy event
-- Default keymaps that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/keymaps.lua
-- Add any additional keymaps here

vim.keymap.set("n", "<F12>", function()
  vim.cmd("write")
  vim.cmd("terminal bash %")
end, { desc = "Run current Bash script" })

vim.opt.cursorline = true
vim.api.nvim_set_hl(0, "CursorLine", {
  bg = "#2e3440",
})
