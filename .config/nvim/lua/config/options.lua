-- Options are automatically loaded before lazy.nvim startup.
-- Keep yanks separate from the system clipboard; <leader>y copies to it.
vim.g.omarchy_remote_clipboard_sync = false
require("config.remote_clipboard").setup()
vim.opt.clipboard = ""

vim.opt.relativenumber = true
vim.g.autoformat = false

-- Indentation
vim.opt.shiftwidth = 4
vim.opt.tabstop = 4
vim.opt.softtabstop = 4
vim.opt.expandtab = true
vim.opt.smartindent = true

-- Interface
vim.opt.cursorlineopt = "number"
vim.opt.list = false -- no markers for trailing spaces and tabs
vim.opt.mousemoveevent = true
vim.opt.pumheight = 12
vim.opt.title = false
vim.opt.shortmess:remove("I") -- show the default intro screen (LazyVim hides it)

vim.opt.spelllang = "en_gb"

-- Time allowed between the keys of a mapping such as gcc (LazyVim uses 300ms)
vim.opt.timeoutlen = 1000

-- Show markup as written, e.g. quotes in JSON (LazyVim hides it with conceallevel=2). render-markdown sets its own in markdown buffers
vim.opt.conceallevel = 0
