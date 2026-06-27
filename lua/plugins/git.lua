return {
  {
    "lewis6991/gitsigns.nvim",
    enabled = vim.fn.executable "git" == 1,
    event   = { "BufReadPost", "BufNewFile" },
    opts    = {
      signs = {
        add          = { text = "▎" },
        change       = { text = "▎" },
        delete       = { text = "" },
        topdelete    = { text = "" },
        changedelete = { text = "▎" },
        untracked    = { text = "▎" },
      },
      on_attach = function(bufnr)
        local gs = package.loaded.gitsigns
        local map = function(mode, keys, func, desc)
          vim.keymap.set(mode, keys, func, { buffer = bufnr, desc = desc })
        end

        -- navigation
        map("n", "]g", function()
          if vim.wo.diff then return "]g" end
          vim.schedule(function() gs.next_hunk() end)
          return "<Ignore>"
        end, "Next Git hunk")

        map("n", "[g", function()
          if vim.wo.diff then return "[g" end
          vim.schedule(function() gs.prev_hunk() end)
          return "<Ignore>"
        end, "Previous Git hunk")

        -- actions
        map("n", "<leader>gs", gs.stage_hunk, "Stage Git hunk")
        map("n", "<leader>gh", gs.reset_hunk, "Reset Git hunk")
        map("v", "<leader>gs", function() gs.stage_hunk { vim.fn.line ".", vim.fn.line "v" } end, "Stage Git hunk")
        map("v", "<leader>gh", function() gs.reset_hunk { vim.fn.line ".", vim.fn.line "v" } end, "Reset Git hunk")
        map("n", "<leader>gS", gs.stage_buffer, "Stage Git buffer")
        map("n", "<leader>gu", gs.undo_stage_hunk, "Unstage Git hunk")
        map("n", "<leader>gr", gs.reset_buffer, "Reset Git buffer")
        map("n", "<leader>gp", gs.preview_hunk, "Preview Git hunk")
        map("n", "<leader>gl", function() gs.blame_line { full = false } end, "View Git blame")
        map("n", "<leader>gL", function() gs.blame_line { full = true } end, "View full Git blame")
        map("n", "<leader>gd", gs.diffthis, "View Git diff")

        -- text objects
        map({ "o", "x" }, "ih", ":<C-U>Gitsigns select_hunk<CR>", "Select Git hunk")
      end,
    },
  },
}
