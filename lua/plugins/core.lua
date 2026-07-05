return {
  { "nvim-lua/plenary.nvim",       lazy = true },
  { "echasnovski/mini.bufremove",  lazy = true },
  { "MunifTanjim/nui.nvim",        lazy = true },
  { "nvim-tree/nvim-web-devicons", lazy = true },
  { "Slotos/telescope-lsp-handlers.nvim", lazy = false},

  {
    "NMAC427/guess-indent.nvim",
    event = "BufReadPre",
    config = function(_, opts)
      require("guess-indent").setup(opts)
    end,
  },

  -- autopairs
  {
    "windwp/nvim-autopairs",
    event = "InsertEnter",
    opts = {
      check_ts = true,
      ts_config = { java = false },
      fast_wrap = {
        map = "<M-e>",
        chars = { "{", "[", "(", '"', "'" },
        pattern = string.gsub([[ [%'%"%)%>%]%)%}%,] ]], "%s+", ""),
        offset = 0,
        end_key = "$",
        keys = "qwertyuiopzxcvbnmasdfghjkl",
        check_comma = true,
        highlight = "PmenuSel",
        highlight_grey = "LineNr",
      },
    },
    config = function(_, opts)
      local npairs = require "nvim-autopairs"
      npairs.setup(opts)
      local cmp_ok, cmp = pcall(require, "cmp")
      if cmp_ok then
        cmp.event:on("confirm_done", require("nvim-autopairs.completion.cmp").on_confirm_done { tex = false })
      end
    end,
  },

  -- which-key
  {
    "folke/which-key.nvim",
    event = "VeryLazy",
    opts = {
      icons = { separator = "" },
      disable = { filetypes = { "TelescopePrompt" } },
    },
    config = function(_, opts)
      local wk = require "which-key"
      wk.setup(opts)
      -- register group labels
      wk.add {
        { "<leader>b",  group = "Buffers" },
        { "<leader>bs", group = "Sort Buffers" },
        { "<leader>f",  group = "Find" },
        { "<leader>g",  group = "Git" },
        { "<leader>l",  group = "LSP" },
        { "<leader>p",  group = "Packages" },
        { "<leader>S",  group = "Session" },
        { "<leader>t",  group = "Terminal" },
        { "<leader>u",  group = "UI" },
      { "gd", desc = "Go to definition" },
      { "gD", desc = "Go to declaration" },
      { "gr", desc = "Go to references" },
      { "gI", desc = "Go to implementation" },
      { "gy", desc = "Go to type definition" },
      { "gK", desc = "Go to signature help" },
      }
    end,
  },

  -- toggleterm
  {
    "akinsho/toggleterm.nvim",
    cmd = { "ToggleTerm", "TermExec" },
    opts = {
      highlights = {
        Normal       = { link = "Normal" },
        NormalNC     = { link = "NormalNC" },
        NormalFloat  = { link = "NormalFloat" },
        FloatBorder  = { link = "FloatBorder" },
        StatusLine   = { link = "StatusLine" },
        StatusLineNC = { link = "StatusLineNC" },
        WinBar       = { link = "WinBar" },
        WinBarNC     = { link = "WinBarNC" },
      },
      size = 10,
      on_create = function(t)
        vim.opt_local.foldcolumn = "0"
        vim.opt_local.signcolumn = "no"
        if t.hidden then
          local toggle = function() t:toggle() end
          for _, key in ipairs { "<C-'>", "<F7>" } do
            vim.keymap.set({ "n", "t", "i" }, key, toggle, { desc = "Toggle terminal", buffer = t.bufnr })
          end
        end
      end,
      shading_factor = 2,
      direction = "float",
      float_opts = { border = "rounded" },
    },
  },

  -- smart window splits
  {
    "mrjones2014/smart-splits.nvim",
    lazy = true,
    opts = {
      ignored_filetypes = { "nofile", "quickfix", "qf", "prompt" },
      ignored_buftypes  = { "nofile" },
    },
  },

  -- window picker (used by neo-tree)
  {
    "s1n7ax/nvim-window-picker",
    lazy = true,
    main = "window-picker",
    opts = { picker_config = { statusline_winbar_picker = { use_winbar = "smart" } } },
  },

  -- colorizer
  {
    "NvChad/nvim-colorizer.lua",
    event = "BufReadPre",
    cmd = {
      "ColorizerToggle",
      "ColorizerAttachToBuffer",
      "ColorizerDetachFromBuffer",
      "ColorizerReloadAllBuffers",
    },
    opts = { user_default_options = { names = false } },
  },

  -- comment
  {
    "numToStr/Comment.nvim",
    keys = {
      { "gc", mode = { "n", "v" }, desc = "Comment toggle linewise" },
      { "gb", mode = { "n", "v" }, desc = "Comment toggle blockwise" },
    },
    opts = function()
      local ok, tcc = pcall(require, "ts_context_commentstring.integrations.comment_nvim")
      return ok and tcc and { pre_hook = tcc.create_pre_hook() } or {}
    end,
  },

  -- snacks
  {
    "folke/snacks.nvim",
    priority = 1000,
    lazy = false,
    opts = {
      -- enabled
      input        = { enabled = true },
      notifier     = {
        enabled = true,
        timeout = 3000,
        style   = "fancy",
      },
      dashboard    = {
        enabled = true,
        preset = {
          header = table.concat({
            "⠈⠻⢿⣿⣿⣶⣦⣤⣀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⢀⣀⡤⠤⠤⠐⠒⠒⠰⠒⠒⠤⠤⢄⣀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀",
            "⠀⠀⠀⠛⢿⣿⣿⣿⣿⣿⣿⣶⣤⣀⡀⠀⢐⡶⠖⠛⠉⠁⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠉⠓⠦⣀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀",
            "⣀⠀⠀⠀⠀⠈⠻⣿⣿⣿⣿⣿⣿⣿⠿⠋⠁⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⢄⠀⠀⠀⠙⢢⡀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀",
            "⣿⣿⣦⣀⠀⠀⠀⠀⠙⠿⣿⣿⡿⠁⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠑⢄⠠⡀⠀⠙⢦⡀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀",
            "⠹⣿⣿⣿⣷⣦⣀⠀⠀⠀⢀⠏⠀⠀⠀⠀⠀⠀⠀⢀⠀⠄⣀⠀⠀⠀⠀⠀⠀⠀⠀⠐⠠⡀⢀⠑⡀⠀⠑⢌⠢⡀⠐⡡⡀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀",
            "⠀⠈⢿⣿⣿⣿⣿⣷⣦⣠⠋⠀⠀⠀⠀⠀⠀⠀⠀⠘⡀⠀⠈⠙⠢⢄⠀⠀⠀⠀⠀⠀⠀⠈⠢⡑⢜⢄⢀⠀⠱⡙⢄⠈⢊⢆⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀",
            "⠀⠀⠀⠙⣿⣿⣿⣿⣿⠃⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⢁⠀⠀⠀⠀⠀⠈⠒⢄⡀⠀⠀⠀⠀⠂⠈⠀⢆⢲⠁⡢⣈⢀⠢⡢⠡⠢⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀",
            "⠀⠀⠀⠀⠈⠻⣿⣿⠃⠀⠀⠀⠀⠀⠀⠠⠁⠀⠀⠀⠈⡆⠀⡀⡀⠀⠀⠀⠀⠉⣓⠄⡀⠀⢀⠑⠑⣌⠋⢳⡈⢪⠳⣧⠱⡡⠳⠣⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀",
            "⠀⠀⠀⠀⠀⠀⢈⠇⠀⠀⠀⠀⠀⠀⠀⡄⠀⠀⠀⠀⠀⢰⣐⠎⠀⠀⠀⠀⢀⣴⠞⢃⢘⡐⢄⡀⠠⡈⠢⣄⠱⣌⡰⠀⠣⡘⡤⣃⢣⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀",
            "⠀⠀⠀⠀⠀⢀⠏⡀⠀⠀⠀⠀⠀⠀⠰⠀⠀⠀⠀⠀⡇⠀⠏⠘⠻⠀⠎⣴⢿⠝⣋⣟⡃⠀⠀⠈⠢⡈⠑⢌⠓⢌⠳⡸⠃⠹⡜⡝⡞⡆⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀",
            "⠀⠀⠀⠀⠀⡌⣰⡇⠀⠀⠀⠀⠀⠀⡀⠀⠀⠀⠀⠀⡄⠀⠘⡀⢸⠸⣦⠏⢎⡪⡃⠀⢀⢠⠀⠀⠀⠀⠑⢄⠈⠪⡳⡙⣆⣼⠱⡌⣷⢰⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀",
            "⠀⠀⠀⠀⡸⢰⠻⡃⠀⠀⠀⠀⠀⠀⡇⠀⠀⠀⠀⠀⠃⠀⠀⢃⠀⠀⠛⠀⠔⠀⠀⢀⠂⠂⠁⠀⠀⠀⠀⠀⠑⢕⢈⠪⡪⣣⡇⢱⠸⡞⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀",
            "⠀⠀⠀⢠⢡⢃⡇⠂⠀⠀⠀⠀⠀⢀⠀⠀⠀⠀⠀⠀⡄⠀⡄⠈⡀⠀⠀⠀⠀⠀⡠⡁⡀⠀⠀⠀⠀⠀⠀⠀⠀⠀⢦⡀⡈⢪⡳⡄⡆⣵⡇⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀",
            "⠀⠀⠀⠇⡌⢸⠃⠀⠀⠀⠀⠀⠀⢠⠀⠀⠀⠀⠀⠀⡇⡇⣧⠀⠇⠀⠀⠀⠀⠀⠀⠁⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠈⡏⢞⢄⠱⡜⢧⠋⡇⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀",
            "⠀⠀⡸⢰⠀⣼⢸⠀⠀⠀⠀⠀⠀⢸⢸⠀⠀⠀⠀⠀⡇⡇⣿⠀⢸⠀⠀⠠⡒⠀⠀⠀⠀⠀⠀⣀⠀⠀⠀⠀⠀⠀⠀⡆⢸⡟⡄⡘⣄⠑⣥⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀",
            "⠀⢀⠃⡏⠀⡟⢸⠀⠀⠀⠀⠀⠀⢸⠈⠀⠀⠀⠀⠀⠁⢟⠹⠂⢘⡀⣀⡀⡁⠀⠀⠀⠀⢀⠔⡟⠀⠀⠀⠀⠀⠀⠀⡇⠀⢿⠹⡕⡘⡄⠌⢄⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀",
            "⠀⢸⢠⠁⢠⡇⢸⠀⠀⢠⠀⠀⠀⢸⠀⠀⠀⠀⠀⢰⢰⢸⢐⢰⠀⡇⠀⠀⠈⠀⠀⣠⠞⣵⡷⠀⠀⠀⠀⠀⠀⠀⢠⠁⠀⠈⣇⠰⡰⢩⠌⡌⢆⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀",
            "⠀⡏⢸⠀⢸⡇⠈⠀⠀⢸⠀⠀⠀⠸⠀⠀⠀⠀⠀⠘⡈⣼⠈⢸⢠⠃⠀⠀⠀⠀⡜⣣⡽⠋⠀⠀⠀⠀⠀⠀⠀⠀⠸⠀⠀⠀⠸⡄⠇⢺⡘⡜⡘⡀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀",
            "⠀⡇⣼⠀⢸⡧⠀⠀⠀⢸⠀⠀⠀⢸⢠⡆⠀⠀⠀⡆⢇⣿⢸⡇⡶⡀⠀⠀⠀⠰⠷⠊⠀⠀⠀⠀⠀⠀⠀⠀⠀⢀⠃⠀⠀⠀⠀⢻⣼⢸⢡⠴⣱⢣⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀",
            "⠀⡇⣿⠀⢸⢁⠀⠀⠀⢸⠀⠀⠀⠸⠈⠇⠀⠀⠀⠹⠸⠘⠣⣣⢃⠇⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⡜⠀⠀⠀⠀⠀⠀⠋⢿⠀⢞⠴⡎⡄⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀",
            "⠀⢠⢹⠀⢸⣤⠄⠀⠀⢨⠀⠀⠀⠀⢸⠀⢀⠀⢸⢧⡇⣠⠇⡄⡍⡳⣦⣀⣀⣀⠀⠀⠀⠀⠀⠀⢀⣀⣠⡴⠊⠀⠀⠀⠀⠀⠀⠀⠀⠀⠙⠦⣦⣱⢇⠀⠀⠀⠀⠀⢀⡀⠀⠀⠀⠀⠀⠀⠀⠀",
            "⠀⠈⡜⡆⠀⡇⠀⠀⠀⠀⠀⠀⠀⠀⡜⢠⠈⠀⠀⠈⡆⠸⡸⢙⠌⠪⡪⠢⡀⠈⠉⡽⠉⡛⢍⠁⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠉⣿⣷⡖⠒⢖⡦⠉⠈⠉⠒⠒⠒⠉⠉⠉⠉",
            "⠀⠀⠐⣵⡀⡇⣀⠀⠀⢀⠀⠀⡄⣀⣇⣼⡀⡄⠀⡆⣄⡀⢣⢣⢮⠢⣈⠐⠮⣲⣄⣰⣵⠿⠋⠱⡀⡀⠀⠀⠀⠀⠀⠀⠀⢈⠁⠀⠀⠀⠀⠀⠀⢠⣿⣿⡧⢢⠟⠀⢀⡔⠀⠀⠀⠀⠀⠀⠀⠀",
            "⠀⠀⠀⠙⣕⠇⠀⠀⠀⠀⠀⡅⡇⠀⠠⠃⠆⠃⠀⢃⣄⠂⠬⠬⠮⠦⠡⠥⠶⣲⣿⠉⠀⠀⠀⠀⠈⡄⠀⠀⠀⠀⠀⠀⠀⠀⠇⠀⠀⠀⠀⡀⠤⢐⣿⣿⠗⠃⡠⠐⠁⠀⠀⠀⠀⠀⠀⠀⠀⠀",
            "⠀⠀⠀⠀⠐⢅⢸⠀⠀⡆⠀⡇⡇⠀⠀⠸⢰⠼⠊⠁⠀⠀⠀⠀⠀⠀⠐⠠⡀⠈⠉⠓⠢⢄⡀⠀⠚⠀⠈⠡⣄⠀⠀⠀⠀⠘⠠⠤⠒⠊⠁⠀⢀⡨⠞⠁⠔⠊⠀⠀⠀⠀⠀⠀⣀⠔⠁⠀⠀⠀",
            "⠀⠀⠀⠀⠀⢸⢸⠀⠀⠀⠀⠁⠃⠀⢀⠔⠁⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠁⠂⠄⣀⠀⠈⠉⠒⠠⠤⢀⣀⠀⠀⠀⠀⠀⠀⠀⠀⢀⡠⠔⠉⠀⠀⠀⠀⠀⠀⠰⠀⠀⠀⠈⠀⠀⠀⠀⠀⠄",
            "⠀⠀⠀⠀⠀⢸⡆⠀⠀⣶⠀⢀⢠⢀⠎⠀⠀⠀⢀⣀⡀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠈⠑⠒⠤⢄⣀⡀⠀⠈⠉⠉⠉⠉⡉⡉⢍⠄⠀⠀⠀⠀⠀⢒⠄⢀⠀⠀⡇⡐⠀⠀⡠⠂⠁⠀⠀⠀",
            "⠀⠀⠀⠀⠀⠘⡇⠀⠀⡏⠀⢸⢸⠘⠀⠀⠀⠀⠀⠂⢲⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⡀⠨⡊⠀⠁⠀⠀⠀⠀⠀⠀⠈⡀⢸⠀⠀⠈⠀⢀⡐⠀⠀⠀⠀⡠⠊",
            "⠀⠀⠀⠀⠀⠀⡇⠁⠀⡇⡇⡆⡆⡇⠀⠀⠀⠀⠀⠐⢺⠀⠀⠀⢆⠦⢊⠄⠀⠀⡀⠤⢀⠄⠀⠀⠀⠀⠀⠀⠀⠀⡠⡪⡠⠊⡀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠐⡄⡗⠶⣄⠀⠀⠀⠀⠀⡠⠊⠀⠀",
            "⠀⠀⠀⠀⠀⠀⡇⠀⠀⡇⢠⢡⢁⡇⠀⠀⠀⠀⠀⠀⠀⠁⠂⠀⠀⠑⠀⠀⠈⢀⠀⠁⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠈⢊⠀⠊⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠈⠣⢀⠀⠛⠓⠒⠒⠦⠤⡀⠀⢀",
            "⠀⠀⠀⠀⠀⠀⢸⠀⠀⡿⠈⡌⡜⢰⠀⠀⠀⠀⠑⠤⡀⠀⠀⠀⠇⠀⣗⠅⠪⠔⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⡰⡕⠁⠀⠀⠀⠀⠀⠀⠀⠀⠰⠒⠒⠐⠄⠀⠈⠑⢤⡀⠀⠀⠀⠀⠈⠑⠥",
            "⠀⠀⠀⠀⠀⠀⢸⠀⠀⣣⢁⢃⢁⢸⠀⠀⠀⠀⠀⠀⠀⠁⠢⡀⠀⢘⠅⡈⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⡔⡐⢀⣀⣀⣀⠀⠀⠀⠀⠀⠀⠀⠈⠀⠀⠀⢂⠀⠀⠀⠈⠑⢧⡀⠀⠀⠀⠀",
            "⠀⠀⠀⠀⠀⠀⠈⡇⠀⡇⢎⠞⡜⡜⡄⠀⠈⠳⣄⠀⠀⠈⠲⡈⢢⠔⠈⢀⠤⠒⠒⠒⠒⠂⠈⠉⠉⠁⠀⠀⢰⠲⠈⠁⢁⠤⠒⠀⠀⠀⠀⠀⠀⠀⠀⠐⡄⠀⠈⢆⠀⠀⠀⠀⠀⠳⡀⠀⠀⠀",
            "⠀⠀⠀⠀⠀⠀⠀⡇⠀⠃⠈⡌⢦⢡⠇⠀⠀⠀⠀⠑⠢⢄⠀⢀⠄⠀⠀⠁⠀⠀⠒⠀⠉⠄⠀⠀⠀⠀⢀⠌⠁⠃⡠⠊⠁⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⢡⠀⠀⠈⠀⠀⠀⠀⠀⠀⠈⡇⠀⠀",
            "⠀⠀⠀⠀⠀⠀⠀⢹⠀⠂⡆⠘⡜⢇⢳⠀⠐⠀⠀⠀⠂⠀⣽⠎⠀⡀⠀⢀⠎⠀⠀⠀⡘⠀⠀⠀⠀⠀⠆⠀⠀⠞⠒⠒⠒⠢⢄⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⡆⠀⠀⠀⠀⠀⠀⠀⠀⠀⣧⠀⠀",
          }, "\n"),
          keys = {
            { icon = " ", key = "n", desc = "New File", action = ":ene | startinsert", },
            { icon = " ", key = "f", desc = "Find File", action = ":lua Snacks.dashboard.pick('files')", },
            { icon = "󰈙 ", key = "o", desc = "Recents", action = ":lua Snacks.dashboard.pick('oldfiles')", },
            { icon = "󰈭 ", key = "g", desc = "Find Word", action = ":lua Snacks.dashboard.pick('live_grep')" },
            { icon = " ", key = "'", desc = "Bookmarks", action = ":lua Snacks.dashboard.pick('marks')", },
          },
        },
      },
      formats      = {
        key = function(item)
          return { { "[", hl = "special" }, { item.key, hl = "key" }, { "]", hl = "special" } }
        end,
      },
      indent       = {
        enabled = true,
        char = "▏",
        scope = { show_start = false, show_end = false },
        exclude = {
          buftypes = { "nofile", "terminal" },
          filetypes = {
            "help", "alpha", "dashboard", "lazy", "neo-tree",
            "Trouble", "aerial", "NvimTree",
          },
        },
      },
      words        = { enabled = true },
      -- disabled
      picker       = { enabled = false },
      scroll       = { enabled = false },
      animate      = { enabled = false },
      lazygit      = { enabled = false },
      git          = { enabled = false },
      gitbrowse    = { enabled = false },
      bigfile      = { enabled = false },
      quickfile    = { enabled = false },
      statuscolumn = { enabled = false },
      terminal     = { enabled = false },
      zen          = { enabled = false },
      dim          = { enabled = false },
      scope        = { enabled = false },
      scratch      = { enabled = false },
      toggle       = { enabled = false },
      styles       = {},
    },
  },
}
