return {
  {
    "nvimtools/none-ls.nvim",
    event = { "BufReadPost", "BufNewFile" },
    dependencies = {
      "nvim-lua/plenary.nvim",
      {
        "jay-babu/mason-null-ls.nvim",
        cmd  = { "NullLsInstall", "NullLsUninstall" },
        opts = {
          ensure_installed = {},
          automatic_installation = false,
          handlers = {},
        },
      },
    },
    config = function()
      local null_ls = require "null-ls"
      null_ls.setup {
        border = "rounded",
        -- sources go here as you install formatters/linters via Mason.
        -- Examples (uncomment what you need):
        sources = {
          -- formatters
          -- null_ls.builtins.formatting.stylua,
          -- null_ls.builtins.formatting.prettier,
          -- null_ls.builtins.formatting.black,
          -- null_ls.builtins.formatting.shfmt,

          -- diagnostics / linters
          -- null_ls.builtins.diagnostics.eslint_d,
          -- null_ls.builtins.diagnostics.shellcheck,
        },
        on_attach = function(client, bufnr)
          -- format on save if the server supports it
          if client.supports_method "textDocument/formatting" then
            vim.api.nvim_create_autocmd("BufWritePre", {
              buffer = bufnr,
              callback = function()
                vim.lsp.buf.format {
                  bufnr = bufnr,
                  -- only format with null-ls when it's available
                  filter = function(c) return c.name == "null-ls" end,
                }
              end,
            })
          end
        end,
      }
    end,
  },
}
