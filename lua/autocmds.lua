local function augroup(name)
  return vim.api.nvim_create_augroup(name, { clear = true })
end

-- highlight on yank
vim.api.nvim_create_autocmd("TextYankPost", {
  group = augroup "highlight_yank",
  callback = function()
    vim.highlight.on_yank { higroup = "Visual", timeout = 150 }
  end,
})

-- resize splits on window resize
vim.api.nvim_create_autocmd("VimResized", {
  group = augroup "resize_splits",
  callback = function()
    local current_tab = vim.fn.tabpagenr()
    vim.cmd "tabdo wincmd ="
    vim.cmd("tabnext " .. current_tab)
  end,
})

-- close certain filetypes with just q
vim.api.nvim_create_autocmd("FileType", {
  group = augroup "close_with_q",
  pattern = {
    "help",
    "lspinfo",
    "man",
    "notify",
    "qf",
    "query",
    "spectre_panel",
    "startuptime",
    "tsplayground",
    "neotest-output",
    "checkhealth",
    "neotest-summary",
    "neotest-output-panel",
  },
  callback = function(event)
    vim.bo[event.buf].buflisted = false
    vim.keymap.set("n", "q", "<cmd>close<cr>", { buffer = event.buf, silent = true })
  end,
})

-- wrap and spell in text filetypes
vim.api.nvim_create_autocmd("FileType", {
  group = augroup "wrap_spell",
  pattern = { "gitcommit", "markdown" },
  callback = function()
    vim.opt_local.wrap = true
    vim.opt_local.spell = true
  end,
})

-- restore cursor position on file open
vim.api.nvim_create_autocmd("BufReadPost", {
  group = augroup "restore_cursor",
  callback = function()
    local mark = vim.api.nvim_buf_get_mark(0, '"')
    local lcount = vim.api.nvim_buf_line_count(0)
    if mark[1] > 0 and mark[1] <= lcount then
      pcall(vim.api.nvim_win_set_cursor, 0, mark)
    end
  end,
})

-- auto create parent directories on save
vim.api.nvim_create_autocmd("BufWritePre", {
  group = augroup "auto_create_dir",
  callback = function(event)
    if event.match:match "^%w%w+://" then return end
    local file = vim.loop.fs_realpath(event.match) or event.match
    vim.fn.mkdir(vim.fn.fnamemodify(file, ":p:h"), "p")
  end,
})

-- remove trailing whitespace on save
vim.api.nvim_create_autocmd("BufWritePre", {
  group = augroup "trim_whitespace",
  callback = function()
    local save = vim.fn.winsaveview()
    vim.cmd [[%s/\s\+$//e]]
    vim.fn.winrestview(save)
  end,
})

vim.api.nvim_create_autocmd("FileType", {
  group = augroup("treesitter_highlight"),
  callback = function()
    pcall(vim.treesitter.start)
  end,
})

vim.api.nvim_create_autocmd({ "BufNewFile", "BufRead" }, {
  group = augroup "h_as_c",
  pattern = "*.h",
  callback = function()
    vim.bo.filetype = "c"
  end,
})

vim.api.nvim_create_autocmd({ "BufEnter", "BufWinEnter" }, {
  group = augroup "filetype_on_enter",
  callback = function()
    if vim.bo.filetype == "" and vim.api.nvim_buf_get_name(0) ~= "" then
      vim.cmd "filetype detect"
    end
  end,
})

vim.api.nvim_create_autocmd("FileType", {
  group = augroup "no_fillchars",
  pattern = { "neo-tree" },
  callback = function()
    vim.opt_local.fillchars = { eob = " " }
  end,
})

vim.api.nvim_create_autocmd("LspAttach", {
  callback = function(args)
    local buf = args.buf
    local client = vim.lsp.get_client_by_id(args.data.client_id)
    vim.notify("on_attach: " .. client.name, vim.log.levels.INFO)

    local map = function(keys, func, desc)
      vim.keymap.set("n", keys, func, { buffer = buf, desc = desc })
    end

    map("gd", function() require("telescope.builtin").lsp_definitions({ show_line = false }) end, "Go to definition")
    map("gD", vim.lsp.buf.declaration, "Go to declaration")
    map("gr", function() require("telescope.builtin").lsp_references({ show_line = false }) end, "Go to references")
    map("gI", function() require("telescope.builtin").lsp_implementations({ show_line = false }) end, "Go to implementation")
    map("gy", function() require("telescope.builtin").lsp_type_definitions({ show_line = false }) end, "Go to type definition")
    map("K", vim.lsp.buf.hover, "Hover documentation")
    map("gK", vim.lsp.buf.signature_help, "Signature help")
    map("<leader>la", vim.lsp.buf.code_action, "Code action")
    map("<leader>lr", vim.lsp.buf.rename, "Rename symbol")
    map("<leader>lf", function() vim.lsp.buf.format { async = true } end, "Format buffer")
    map("<leader>ll", vim.diagnostic.open_float, "Line diagnostics")
    map("<leader>lq", vim.diagnostic.setloclist, "Quickfix diagnostics")
    map("<leader>lwa", vim.lsp.buf.add_workspace_folder, "Add workspace folder")
    map("<leader>lwr", vim.lsp.buf.remove_workspace_folder, "Remove workspace folder")
    map("<leader>lwl", function()
      vim.notify(vim.inspect(vim.lsp.buf.list_workspace_folders()), vim.log.levels.INFO, { title = "Workspaces" })
    end, "List workspace folders")

    if client and client.supports_method("textDocument/codeLens") then
      map("<leader>lL", vim.lsp.codelens.run, "Run CodeLens")
      vim.api.nvim_create_autocmd({ "BufEnter", "CursorHold", "InsertLeave" }, {
        buffer = buf,
        callback = vim.lsp.codelens.refresh,
      })
    end
  end,
})
