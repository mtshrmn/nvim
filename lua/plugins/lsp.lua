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

  -- lspconfig
  {
    "neovim/nvim-lspconfig",
    lazy = false,
    dependencies = {
      "mason.nvim",
      "hrsh7th/cmp-nvim-lsp",
      "nvim-telescope/telescope.nvim",
      "Slotos/telescope-lsp-handlers.nvim",
    },
    config = function()
    setup_diagnostics()

    vim.lsp.config("*", {
      capabilities = require("cmp_nvim_lsp").default_capabilities(),
    })

    vim.lsp.config("clangd", {
      cmd = { "clangd", "--background-index" },
      filetypes = { "c", "cpp", "objc", "objcpp" },
      root_markers = { "compile_commands.json", ".clangd", ".git" },
    })

    vim.lsp.config("rust_analyzer", {
      filetypes = { "rust" },
      root_markers = { "Cargo.toml", ".git" },
      settings = {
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
    })

    vim.lsp.enable({ "clangd", "rust_analyzer" })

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
