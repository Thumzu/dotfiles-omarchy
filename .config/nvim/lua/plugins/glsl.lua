-- GLSL shaders: highlighting, plus completion from glsl_analyzer
return {
  { "nvim-treesitter/nvim-treesitter", opts = { ensure_installed = { "glsl" } } },
  { "neovim/nvim-lspconfig", opts = { servers = { glsl_analyzer = {} } } },
}
