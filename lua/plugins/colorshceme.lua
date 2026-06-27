return {
  { "atelierbram/Base2Tone-nvim", lazy = true },
  { "ramojus/mellifluous.nvim",   lazy = true },
  { "rainglow/vim",               lazy = true, name = "rainglow" },
  {
    "bettervim/yugen.nvim",
    lazy = false,
    priority = 1000,
    config = function()
      vim.cmd.colorscheme "yugen"
    end,
  },
  {
    "projekt0n/github-nvim-theme",
    lazy = true,
    config = function()
      require("github-theme").setup({
        options = { transparent = true },
      })
    end,
  },
  {
    "xiyaowong/transparent.nvim",
    lazy = false,
    priority = 999,
    config = function()
      require("transparent").setup({
        extra_groups = {
          "NormalFloat",
          "NvimTreeNormal",
          "NeoTreeNormal",
          "NeoTreeNormalNC",
        },
      })
    end,
  },
}
