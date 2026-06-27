return {
  {
    "nvim-telescope/telescope.nvim",
    dependencies = {
      "nvim-lua/plenary.nvim",
      {
        "nvim-telescope/telescope-fzf-native.nvim",
        enabled = vim.fn.executable "make" == 1,
        build   = "make",
      },
    },
    cmd          = "Telescope",
    keys         = {
      -- files
      { "<leader>ff",    function() require("telescope.builtin").find_files({ cwd = vim.fn.getcwd() }) end, desc = "Find files" },
      { "<leader>fw",    function() require("telescope.builtin").live_grep({ cwd = vim.fn.getcwd() }) end,  desc = "Find words" },
      -- { "<leader>ff",    "<cmd>Telescope find_files<cr>",                                                  desc = "Find files" },
      { "<leader>fF",    "<cmd>Telescope find_files hidden=true no_ignore=true<cr>",                        desc = "Find all files" },
      -- { "<leader>fw",    "<cmd>Telescope live_grep<cr>",                                                   desc = "Find words" },
      { "<leader>fW",    "<cmd>Telescope grep_string<cr>",                                                  desc = "Find words in all files" },
      { "<leader>fb",    "<cmd>Telescope buffers<cr>",                                                      desc = "Find buffers" },
      { "<leader>fc",    "<cmd>Telescope grep_string<cr>",                                                  desc = "Find word under cursor" },
      { "<leader>fC",    "<cmd>Telescope commands<cr>",                                                     desc = "Find commands" },
      { "<leader>fk",    "<cmd>Telescope keymaps<cr>",                                                      desc = "Find keymaps" },
      { "<leader>fh",    "<cmd>Telescope help_tags<cr>",                                                    desc = "Find help" },
      { "<leader>fm",    "<cmd>Telescope man_pages<cr>",                                                    desc = "Find man" },
      { "<leader>fn",    "<cmd>Telescope notify<cr>",                                                       desc = "Find notifications" },
      { "<leader>fo",    "<cmd>Telescope oldfiles<cr>",                                                     desc = "Find history" },
      { "<leader>fr",    "<cmd>Telescope registers<cr>",                                                    desc = "Find registers" },
      { "<leader>ft",    "<cmd>Telescope colorscheme<cr>",                                                  desc = "Find themes" },
      { "<leader>f'",    "<cmd>Telescope marks<cr>",                                                        desc = "Find marks" },
      { "<leader>f/",    "<cmd>Telescope current_buffer_fuzzy_find<cr>",                                    desc = "Find words in buffer" },
      { "<leader>f<CR>", "<cmd>Telescope resume<cr>",                                                       desc = "Resume previous search" },
      -- git
      { "<leader>gb",    "<cmd>Telescope git_branches<cr>",                                                 desc = "Git branches" },
      { "<leader>gc",    "<cmd>Telescope git_commits<cr>",                                                  desc = "Git commits (repository)" },
      { "<leader>gC",    "<cmd>Telescope git_bcommits<cr>",                                                 desc = "Git commits (current file)" },
      { "<leader>gt",    "<cmd>Telescope git_status<cr>",                                                   desc = "Git status" },
      -- lsp
      { "<leader>ls",    "<cmd>Telescope lsp_document_symbols<cr>",                                         desc = "Search symbols" },
      { "<leader>lR",    "<cmd>Telescope lsp_references<cr>",                                               desc = "LSP references" },
      { "<leader>lD",    "<cmd>Telescope diagnostics<cr>",                                                  desc = "Search diagnostics" },
    },
    config       = function(_, opts)
      local telescope = require "telescope"
      telescope.setup(opts)
      pcall(telescope.load_extension, "fzf")
      pcall(telescope.load_extension, "notify")
      pcall(telescope.load_extension, "aerial")
    end,
    opts         = function()
      local actions = require "telescope.actions"
      return {
        defaults = {
          prompt_prefix    = "❯ ",
          selection_caret  = "❯ ",
          entry_prefix     = "  ",
          path_display     = { "truncate" },
          sorting_strategy = "ascending",
          layout_config    = {
            horizontal     = { prompt_position = "top", preview_width = 0.55 },
            vertical       = { mirror = false },
            width          = 0.87,
            height         = 0.80,
            preview_cutoff = 120,
          },
          mappings         = {
            i = {
              ["<C-n>"] = actions.cycle_history_next,
              ["<C-p>"] = actions.cycle_history_prev,
              ["<C-j>"] = actions.move_selection_next,
              ["<C-k>"] = actions.move_selection_previous,
              ["<C-q>"] = actions.send_selected_to_qflist + actions.open_qflist,
              ["<Esc>"] = actions.close,
            },
            n = { ["q"] = actions.close },
          },
        },
      }
    end,
  },
}
