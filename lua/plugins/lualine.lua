return {
  "nvim-lualine/lualine.nvim",
  event = "VeryLazy",
  config = function()
    local lualine = require("lualine")

    local function get_hl(group, attr)
      local ok, hl = pcall(vim.api.nvim_get_hl, 0, { name = group, link = false })
      if not ok then return nil end
      local val = hl[attr]
      if not val then return nil end
      return string.format("#%06x", val)
    end

    local function mode_color()
      local colors = {
        n = get_hl("Statement", "fg"),
        i = get_hl("String", "fg"),
        v = get_hl("Visual", "bg") or get_hl("Type", "fg"),
        V = get_hl("Visual", "bg") or get_hl("Type", "fg"),
        c = get_hl("WarningMsg", "fg"),
        R = get_hl("ErrorMsg", "fg"),
      }
      return colors[vim.fn.mode()] or get_hl("Normal", "fg")
    end
    local normal_bg = get_hl("Normal", "bg")
    local normal_fg = get_hl("Normal", "fg")

    lualine.setup({
      options = {
        theme = {
          normal   = { a = { fg = normal_fg, bg = normal_bg }, b = { fg = normal_fg, bg = normal_bg }, c = { fg = normal_fg, bg = normal_bg } },
          insert   = { a = { fg = normal_fg, bg = normal_bg }, b = { fg = normal_fg, bg = normal_bg }, c = { fg = normal_fg, bg = normal_bg } },
          visual   = { a = { fg = normal_fg, bg = normal_bg }, b = { fg = normal_fg, bg = normal_bg }, c = { fg = normal_fg, bg = normal_bg } },
          replace  = { a = { fg = normal_fg, bg = normal_bg }, b = { fg = normal_fg, bg = normal_bg }, c = { fg = normal_fg, bg = normal_bg } },
          command  = { a = { fg = normal_fg, bg = normal_bg }, b = { fg = normal_fg, bg = normal_bg }, c = { fg = normal_fg, bg = normal_bg } },
          inactive = { a = { fg = normal_fg, bg = normal_bg }, b = { fg = normal_fg, bg = normal_bg }, c = { fg = normal_fg, bg = normal_bg } },
        },
        globalstatus = true,
        section_separators = "",
        component_separators = "",
        disabled_filetypes = { "mason", "lazy", "neo-tree", "snacks_dashboard" },
      },
      sections = {
        lualine_a = {},
        lualine_b = {
          { "branch", icon = "  " },
          {
            "filetype",
            icon_only = false, -- change this to false
            separator = "",
            padding = { left = 1, right = 1 },
            colored = true,
          },
          {
            "diff",
            symbols = { added = "  ", modified = "  ", removed = "  " },
            source = function()
              local gs = vim.b.gitsigns_status_dict
              if gs then
                return { added = gs.added, modified = gs.changed, removed = gs.removed }
              end
            end,
          },
        },
        lualine_c = {},
        lualine_x = {
          {
            function()
              local clients = vim.lsp.get_clients({ bufnr = 0 })
              if #clients == 0 then return "" end
              return clients[1].name
            end,
            icon = "",
          },
          {
            function()
              local buf = vim.api.nvim_get_current_buf()
              local ok = pcall(vim.treesitter.get_parser, buf)
              if ok then return "TS" end
              return ""
            end,
            icon = "⬤",
            color = function()
              return { fg = get_hl("String", "fg") }
            end,
          },
          { "location" },
          { "progress" },
          {
            function() return "  " end,
            color = function()
              local c = mode_color()
              return { fg = c, bg = c }
            end,
            padding = 0,
          },
        },
        lualine_y = {},
        lualine_z = {},
      },
    })
  end,
}

