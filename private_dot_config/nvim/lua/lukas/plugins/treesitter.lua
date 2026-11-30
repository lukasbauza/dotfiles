return {
  'nvim-treesitter/nvim-treesitter',
  lazy = false,
  build = ':TSUpdate',
  config = function()
    require("nvim-treesitter").install({
      "c_sharp",
      "javascript",
      "json",
      "kotlin",
      "lua",
      "markdown",
      "python",
      "query",
      "rust",
      "typescript",
      "vim",
      "vimdoc",
      "xml",
      "yaml"
    })
  end,
}
