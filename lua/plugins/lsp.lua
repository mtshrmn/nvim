local function on_attach(client, bufnr)

  vim.notify("on_attach: " .. client.name, vim.log.levels.INFO)
  local map = function(keys, func, desc)
    vim.keymap.set("n", keys, func, { buffer = bufnr, desc = desc })
  end
  -- navigation
  map("gd", vim.lsp.buf.definition, "Go to definition")
  map("gD", vim.lsp.buf.declaration, "Go to declaration")
  map("gr", vim.lsp.buf.references, "Go to references")
  map("gI", vim.lsp.buf.implementation, "Go to implementation")
  map("gy", vim.lsp.buf.type_definition, "Go to type definition")
  -- hover / signature
  map("K", vim.lsp.buf.hover, "Hover documentation")
  map("gK", vim.lsp.buf.signature_help, "Signature help")
  -- actions
  map("<leader>la", vim.lsp.buf.code_action, "Code action")
  map("<leader>lr", vim.lsp.buf.rename, "Rename symbol")
  map("<leader>lf", function() vim.lsp.buf.format { async = true } end, "Format buffer")
  map("<leader>ll", vim.diagnostic.open_float, "Line diagnostics")
  map("<leader>lq", vim.diagnostic.setloclist, "Quickfix diagnostics")
  -- workspace
  map("<leader>lwa", vim.lsp.buf.add_workspace_folder, "Add workspace folder")
  map("<leader>lwr", vim.lsp.buf.remove_workspace_folder, "Remove workspace folder")
  map("<leader>lwl", function()
    vim.notify(vim.inspect(vim.lsp.buf.list_workspace_folders()), vim.log.levels.INFO, { title = "Workspaces" })
  end, "List workspace folders")
  -- codelens
  if client.supports_method "textDocument/codeLens" then
    map("<leader>lL", vim.lsp.codelens.run, "Run CodeLens")
    vim.api.nvim_create_autocmd({ "BufEnter", "CursorHold", "InsertLeave" }, {
      buffer = bufnr,
      callback = vim.lsp.codelens.refresh,
    })
  end
end

local function setup_diagnostics()
  local icons = {
    [vim.diagnostic.severity.ERROR] = " ",
    [vim.diagnostic.severity.WARN]  = " ",
    [vim.diagnostic.severity.HINT]  = "󰠠 ",
    [vim.diagnostic.severity.INFO]  = "󰌵 ",
  }

  vim.diagnostic.config {
    virtual_text     = {
      spacing = 4,
      prefix = "■",
      format = function(diagnostic)
        return diagnostic.message
      end,
    },
    signs            = {
      text = {
        [vim.diagnostic.severity.ERROR] = " ",
        [vim.diagnostic.severity.WARN]  = " ",
        [vim.diagnostic.severity.HINT]  = "󰠠 ",
        [vim.diagnostic.severity.INFO]  = "󰌵 ",
      },
    },
    underline        = true,
    update_in_insert = false,
    severity_sort    = true,
    float            = {
      border    = "rounded",
      source    = "always",
      focusable = false,
    },
  }
end

return {
  -- mason
  {
    "williamboman/mason.nvim",
    cmd = {
      "Mason", "MasonInstall", "MasonUninstall",
      "MasonUninstallAll", "MasonLog", "MasonUpdate",
    },
    build = ":MasonUpdate",
    opts = {
      ui = {
        border = "rounded",
        icons  = {
          package_installed   = "✓",
          package_uninstalled = "✗",
          package_pending     = "⟳",
        },
      },
    },
    config = function(_, opts)
      require("mason").setup(opts)
      -- convenience commands
      vim.api.nvim_create_user_command("MasonUpdateAll", function()
        vim.cmd "Mason"
        vim.notify("Updating all Mason packages...", vim.log.levels.INFO, { title = "Mason" })
      end, { desc = "Update all Mason packages" })
    end,
  },

  -- mason-lspconfig bridge
  {
    "williamboman/mason-lspconfig.nvim",
    cmd          = { "LspInstall", "LspUninstall" },
    event        = "User MasonSetup",
    dependencies = { "mason.nvim" },
    opts         = {
      ensure_installed = {},
      automatic_installation = false,
      handlers = {
        -- default handler: set up every installed server with shared on_attach
        function(server_name)
          require("lspconfig")[server_name].setup {
            on_attach = on_attach,
            capabilities = require("cmp_nvim_lsp").default_capabilities(),
          }
        end,
        -- rust_analyzer: custom inlay hints config
        rust_analyzer = function()
          require("lspconfig").rust_analyzer.setup {
            on_attach    = on_attach,
            capabilities = require("cmp_nvim_lsp").default_capabilities(),
            settings     = {
              ["rust-analyzer"] = {
                inlayHints = {
                  enable                 = true,
                  typeHints              = { enable = true },
                  parameterHints         = { enable = true },
                  chainingHints          = { enable = true },
                  closureReturnTypeHints = { enable = "with_block" },
                  closureParameterHints  = { enable = true },
                },
              },
            },
          }
        end,
      },
    },
  },

  -- lspconfig
  {
    "neovim/nvim-lspconfig",
    event = { "BufReadPost", "BufNewFile" },
    dependencies = {
      "mason.nvim",
      "mason-lspconfig.nvim",
      "hrsh7th/cmp-nvim-lsp",
      "nvim-telescope/telescope.nvim",
      "Slotos/telescope-lsp-handlers.nvim",
    },
    config = function()
      setup_diagnostics()
      vim.lsp.config("*", {
        capabilities = require("cmp_nvim_lsp").default_capabilities(),
      })

      require'telescope-lsp-handlers'.setup()
    end,
  },

  -- schema store for json/yaml LSPs
  { "b0o/SchemaStore.nvim", lazy = true },

  -- lazydev for neovim lua development (replaces neodev)
  {
    "folke/lazydev.nvim",
    ft   = "lua",
    opts = {
      library = {
        { path = "luvit-meta/library", words = { "vim%.uv" } },
      },
    },
  },
  { "Bilal2453/luvit-meta", lazy = true },
}
