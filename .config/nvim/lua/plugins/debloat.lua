-- Parts of LazyVim I don't want. Delete a line to get one back.
-- Indent guides and mini.pairs are deliberately kept.
return {
  { "folke/noice.nvim", enabled = false },
  { "folke/flash.nvim", enabled = false },
  { "folke/which-key.nvim", enabled = false }, -- the key menu in the bottom right
  { "folke/todo-comments.nvim", enabled = false },
  { "folke/trouble.nvim", enabled = false },
  { "folke/persistence.nvim", enabled = false },
  { "MagicDuck/grug-far.nvim", enabled = false },
  -- Oil is the file explorer
  { "nvim-neo-tree/neo-tree.nvim", enabled = false },
  -- Completion: Tab accepts, and no grey preview text
  {
    "saghen/blink.cmp",
    opts = {
      keymap = { preset = "super-tab" }, -- Tab accepts, Enter is just Enter
      completion = { ghost_text = { enabled = false } },
      cmdline = { completion = { ghost_text = { enabled = false } } },
    },
  },
  {
    "folke/snacks.nvim",
    opts = {
      dashboard = { enabled = false }, -- use Neovim's own intro screen
      notifier = { enabled = false },
      words = { enabled = false },
      explorer = { enabled = false },
    },
    keys = {
      { "<leader>n", false }, -- notification history
    },
  },
}
