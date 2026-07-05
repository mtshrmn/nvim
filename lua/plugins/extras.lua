return {
  {
    "lervag/vimtex",
    ft = { "tex" },
    init = function()
      vim.g.tex_flavor              = "latex"
      vim.g.vimtex_view_method      = "zathura"
      vim.g.vimtex_quickfix_mode    = 0
      vim.g.tex_conceal             = "abdmg"
      vim.g.vimtex_compiler_latexmk_engines = { _ = "-xelatex" }
    end,
  },
  {
    "ellisonleao/glow.nvim",
    config = true,
    cmd    = "Glow",
  },
}

