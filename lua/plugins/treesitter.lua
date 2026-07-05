return {
  {
    "nvim-treesitter/nvim-treesitter",
    lazy = false,
    build = ":TSUpdate",
    dependencies = {
      "nvim-treesitter/nvim-treesitter-textobjects",
      "JoosepAlviste/nvim-ts-context-commentstring",
      { "rush-rs/tree-sitter-asm", ft = { "asm" } },
    },
    config = function()
      require("nvim-treesitter").setup({
        ensure_installed = {
          "bash", "c", "cpp", "lua", "luadoc",
          "markdown", "markdown_inline",
          "python", "query", "regex",
          "rust", "toml",
          "vim", "vimdoc",
        },
        highlight = { enable = true },
      })

      require("nvim-treesitter-textobjects").setup({
        select = {
          enable    = true,
          lookahead = true,
          keymaps   = {
            ["ak"] = { query = "@block.outer",       desc = "around block" },
            ["ik"] = { query = "@block.inner",       desc = "inside block" },
            ["ac"] = { query = "@class.outer",       desc = "around class" },
            ["ic"] = { query = "@class.inner",       desc = "inside class" },
            ["a?"] = { query = "@conditional.outer", desc = "around conditional" },
            ["i?"] = { query = "@conditional.inner", desc = "inside conditional" },
            ["af"] = { query = "@function.outer",    desc = "around function" },
            ["if"] = { query = "@function.inner",    desc = "inside function" },
            ["al"] = { query = "@loop.outer",        desc = "around loop" },
            ["il"] = { query = "@loop.inner",        desc = "inside loop" },
            ["aa"] = { query = "@parameter.outer",   desc = "around argument" },
            ["ia"] = { query = "@parameter.inner",   desc = "inside argument" },
          },
        },
        move = {
          enable          = true,
          set_jumps       = true,
          goto_next_start = {
            ["]k"] = { query = "@block.outer",     desc = "Next block start" },
            ["]f"] = { query = "@function.outer",  desc = "Next function start" },
            ["]a"] = { query = "@parameter.inner", desc = "Next argument start" },
          },
          goto_next_end = {
            ["]K"] = { query = "@block.outer",     desc = "Next block end" },
            ["]F"] = { query = "@function.outer",  desc = "Next function end" },
            ["]A"] = { query = "@parameter.inner", desc = "Next argument end" },
          },
          goto_previous_start = {
            ["[k"] = { query = "@block.outer",     desc = "Previous block start" },
            ["[f"] = { query = "@function.outer",  desc = "Previous function start" },
            ["[a"] = { query = "@parameter.inner", desc = "Previous argument start" },
          },
          goto_previous_end = {
            ["[K"] = { query = "@block.outer",     desc = "Previous block end" },
            ["[F"] = { query = "@function.outer",  desc = "Previous function end" },
            ["[A"] = { query = "@parameter.inner", desc = "Previous argument end" },
          },
        },
        swap = {
          enable = true,
          swap_next = {
            [">K"] = { query = "@block.outer",     desc = "Swap next block" },
            [">F"] = { query = "@function.outer",  desc = "Swap next function" },
            [">A"] = { query = "@parameter.inner", desc = "Swap next argument" },
          },
          swap_previous = {
            ["<K"] = { query = "@block.outer",     desc = "Swap previous block" },
            ["<F"] = { query = "@function.outer",  desc = "Swap previous function" },
            ["<A"] = { query = "@parameter.inner", desc = "Swap previous argument" },
          },
        },
      })
    end,
  },
  {
    "nvim-treesitter/nvim-treesitter-textobjects",
    lazy = true,  -- loaded as dependency above
  },
  {
    "JoosepAlviste/nvim-ts-context-commentstring",
    lazy = true,
    opts = { enable_autocmd = false },
  },
  {
    "rush-rs/tree-sitter-asm",
    ft = { "asm" },
  },
}
