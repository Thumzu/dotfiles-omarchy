-- No divider lines or active-tab marker between buffer tabs
return {
  {
    "akinsho/bufferline.nvim",
    opts = {
      options = {
        separator_style = { "", "" },
        indicator = { style = "none" },
      },
    },
  },
}
