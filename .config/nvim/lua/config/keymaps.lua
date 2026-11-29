-- Keymaps are automatically loaded on the VeryLazy event
-- Default keymaps that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/keymaps.lua
-- Add any additional keymaps here

local map = vim.keymap.set

-- Centre the screen after jumps
for _, key in ipairs({ "<C-d>", "<C-u>", "<C-f>", "<C-b>", "G" }) do
  map("n", key, key .. "zz")
end

-- System clipboard
map({ "n", "v" }, "<leader>y", '"+y', { desc = "Yank to clipboard" })
map("n", "<leader>Y", '"+Y', { desc = "Yank line to clipboard" })

-- Paste over / delete without overwriting the register.
-- Drop LazyVim's <leader>dp* profiler keys so <leader>d acts immediately.
for _, key in ipairs({ "<leader>dpp", "<leader>dph", "<leader>dps" }) do
  pcall(vim.keymap.del, "n", key)
end
map("x", "<leader>p", '"_dP', { desc = "Paste, keep register" })
map({ "n", "x" }, "<leader>d", '"_d', { desc = "Delete, keep register" })

-- Replace the word under the cursor (<leader>s is LazyVim's search group)
map("n", "<leader>r", [[:%s/\<<C-r><C-w>\>/<C-r><C-w>/gI<Left><Left><Left>]], { desc = "Replace word" })
