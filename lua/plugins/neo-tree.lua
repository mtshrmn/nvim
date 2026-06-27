return {
  {
    "nvim-neo-tree/neo-tree.nvim",
    branch       = "v3.x",
    dependencies = {
      "nvim-lua/plenary.nvim",
      "nvim-tree/nvim-web-devicons",
      "MunifTanjim/nui.nvim",
      "s1n7ax/nvim-window-picker",
    },
    cmd          = "Neotree",
    keys         = {
      { "<leader>e", "<cmd>Neotree toggle<cr>", desc = "Toggle Explorer" },
      { "<leader>o", "<cmd>Neotree focus<cr>",  desc = "Toggle Explorer Focus" },
    },
    init         = function()
      vim.g.neo_tree_remove_legacy_commands = true
    end,
    opts         = {
      auto_clean_after_session_restore = true,
      close_if_last_window = true,
      sources = { "filesystem", "buffers", "git_status" },
      source_selector = {
        winbar         = true,
        content_layout = "center",
        sources        = {
          { source = "filesystem", display_name = " 󰉓 File" },
          { source = "buffers", display_name = "  Bufs" },
          { source = "git_status", display_name = "  Git" },
        },
      },
      default_component_configs = {
        indent     = { padding = 0 },
        icon       = {
          folder_closed = "",
          folder_open   = "",
          folder_empty  = "󰜌",
          default       = "",
        },
        modified   = { symbol = "" },
        git_status = {
          symbols = {
            added     = "",
            deleted   = "",
            modified  = "",
            renamed   = "󰁕",
            untracked = "",
            ignored   = "",
            unstaged  = "󰄱",
            staged    = "",
            conflict  = "",
          },
        },
      },
      commands = {
        system_open = function(state)
          vim.ui.open(state.tree:get_node():get_id())
        end,
        parent_or_close = function(state)
          local node = state.tree:get_node()
          if (node.type == "directory" or node:has_children()) and node:is_expanded() then
            state.commands.toggle_node(state)
          else
            require("neo-tree.ui.renderer").focus_node(state, node:get_parent_id())
          end
        end,
        child_or_open = function(state)
          local node = state.tree:get_node()
          if node.type == "directory" or node:has_children() then
            if not node:is_expanded() then
              state.commands.toggle_node(state)
            else
              require("neo-tree.ui.renderer").focus_node(state, node:get_child_ids()[1])
            end
          else
            state.commands.open(state)
          end
        end,
        copy_selector = function(state)
          local node     = state.tree:get_node()
          local filepath = node:get_id()
          local filename = node.name
          local modify   = vim.fn.fnamemodify
          local vals     = {
            ["BASENAME"]    = modify(filename, ":r"),
            ["EXTENSION"]   = modify(filename, ":e"),
            ["FILENAME"]    = filename,
            ["PATH (CWD)"]  = modify(filepath, ":."),
            ["PATH (HOME)"] = modify(filepath, ":~"),
            ["PATH"]        = filepath,
            ["URI"]         = vim.uri_from_fname(filepath),
          }
          local options  = vim.tbl_filter(function(v) return vals[v] ~= "" end, vim.tbl_keys(vals))
          if vim.tbl_isempty(options) then return end
          table.sort(options)
          vim.ui.select(options, {
            prompt = "Choose to copy to clipboard:",
            format_item = function(item) return ("%s: %s"):format(item, vals[item]) end,
          }, function(choice)
            local result = vals[choice]
            if result then
              vim.notify(("Copied: `%s`"):format(result))
              vim.fn.setreg("+", result)
            end
          end)
        end,
        find_in_dir = function(state)
          local node = state.tree:get_node()
          local path = node.type == "file" and node:get_parent_id() or node:get_id()
          require("telescope.builtin").find_files { cwd = path }
        end,
        custom_set_root = function(state)
          local node = state.tree:get_node()
          while node and node.type ~= "directory" do
            local parent_id = node:get_parent_id()
            node = parent_id and state.tree:get_node(parent_id) or nil
          end
          if not node then return end
          local path = node:get_id()
          require("neo-tree.sources.filesystem")._navigate_internal(state, path, nil, nil, false)
          vim.cmd("tcd " .. vim.fn.fnameescape(path))
        end,
      },
      window = {
        width = 30,
        mappings = {
          ["<space>"] = false,
          ["[b"]      = "prev_source",
          ["]b"]      = "next_source",
          ["O"]       = "system_open",
          ["Y"]       = "copy_selector",
          ["h"]       = "parent_or_close",
          ["l"]       = "child_or_open",
          ["o"]       = "open",
          ["F"]       = "find_in_dir",
          ["."]       = "custom_set_root",
        },
        fuzzy_finder_mappings = {
          ["<C-j>"] = "move_cursor_down",
          ["<C-k>"] = "move_cursor_up",
        },
      },
      event_handlers = {
        {
          event   = "neo_tree_buffer_enter",
          handler = function() vim.opt_local.signcolumn = "auto" end,
        },
      },
    },
    config       = function(_, opts)
      opts.filesystem = vim.tbl_deep_extend("force", opts.filesystem or {}, {
        bind_to_cwd = false,
        follow_current_file = { enabled = true },
        hijack_netrw_behavior = "open_current",
        use_libuv_file_watcher = vim.fn.has "win32" ~= 1,
      })
      require("neo-tree").setup(opts)

      -- auto-answer "no" to the cwd prompt
      local inputs = require("neo-tree.ui.inputs")
      local orig_confirm = inputs.confirm
      inputs.confirm = function(msg, callback)
        if msg:match("Change cwd") then
          callback(false)
          return
        end
        orig_confirm(msg, callback)
      end
    end,
  },
}
