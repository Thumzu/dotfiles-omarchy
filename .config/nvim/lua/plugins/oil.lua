-- Oil as the file explorer
return {
  {
    "stevearc/oil.nvim",
    lazy = false,
    dependencies = { "nvim-mini/mini.icons" },
    opts = {
      view_options = { show_hidden = true },
      win_options = { signcolumn = "yes:1" },
      float = { border = "rounded" },
      confirmation = { border = "rounded" },
      progress = { border = "rounded" },
    },
    keys = {
      { "-", "<cmd>Oil --float<cr>", desc = "Open parent directory" },
      { "<leader>e", "<cmd>vsplit +Oil<cr>", desc = "Explorer (Oil split)" },
    },
  },
}
