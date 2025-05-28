return {
	{
  "nvim-treesitter/nvim-treesitter",
  build = ":TSUpdate",
  lazy = true,
  config = function()
    require("nvim-treesitter.configs").setup({
      ensure_installed = "all",
      highlight = { enable = true },
    })
  end,
}
}
