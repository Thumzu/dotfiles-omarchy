-- Markdown rendering, as on the Mac: markview on its defaults.
--
-- markview tints headings, code blocks and checkboxes by mixing colours with the
-- Normal background. The terminal is transparent, so Normal has no background and
-- markview falls back to catppuccin's purple (#1E1E2E). This gives it the current
-- Omarchy theme's background instead, and redoes it whenever the theme changes.

local function theme_background()
  local file = io.open(vim.fn.expand("~/.local/state/omarchy/current/theme/colors.toml"))
  if not file then
    return nil
  end
  local bg = ("\n" .. file:read("*a")):match('\nbackground%s*=%s*"(#%x+)"')
  file:close()
  return bg
end

local function color_markview()
  local bg = theme_background()
  if not bg then
    return
  end
  -- How strongly each shade shows (markview's defaults: 0.25, 0.15, 0.2).
  -- Kept faint so the boxes help reading without standing out.
  vim.g.markview_alpha = 0.08 -- headings, checkboxes, quotes
  vim.g.markview_code_alpha = 0.05 -- code blocks
  vim.g.markview_inline_code_alpha = 0.07 -- `inline code`

  local normal = vim.api.nvim_get_hl(0, { name = "Normal", link = false })
  vim.api.nvim_set_hl(0, "Normal", vim.tbl_extend("force", normal, { bg = bg }))
  require("markview.highlights").setup()
  vim.api.nvim_set_hl(0, "Normal", normal) -- back to transparent
end

return {
  -- LazyVim's markdown extra brings render-markdown; markview replaces it
  { "MeanderingProgrammer/render-markdown.nvim", enabled = false },
  {
    "OXY2DEV/markview.nvim",
    lazy = false,
    config = function(_, opts)
      require("markview").setup(opts)
      -- markview recolours on these events too; scheduling runs this after it
      vim.api.nvim_create_autocmd({ "VimEnter", "ColorScheme" }, {
        callback = function()
          vim.schedule(color_markview)
        end,
      })
      color_markview()
    end,
  },

  -- No markdownlint warnings (the Mac has none)
  {
    "mfussenegger/nvim-lint",
    optional = true,
    opts = function(_, opts)
      opts.linters_by_ft = opts.linters_by_ft or {}
      opts.linters_by_ft.markdown = {}
    end,
  },
}
