vim.keymap.del("n", "grr")
vim.keymap.del("n", "gri")
vim.keymap.del("n", "gra")
vim.keymap.del("n", "grn")
vim.keymap.del("n", "grt")
vim.keymap.del("n", "grx")

local map = vim.keymap.set

-- ─── helper: buffer utilities (replaces astronvim.utils.buffer) ──────────────

local function get_listed_bufs()
  local bufs = {}
  for _, b in ipairs(vim.api.nvim_list_bufs()) do
    if vim.api.nvim_buf_is_valid(b) and vim.bo[b].buflisted then
      bufs[#bufs + 1] = b
    end
  end
  return bufs
end

local function get_visual_order_bufs()
  local ok, bufferline = pcall(require, "bufferline")
  if ok then
    local ok2, elements = pcall(function() return bufferline.get_elements().elements end)
    if ok2 and elements and #elements > 0 then
      local bufs = {}
      for _, el in ipairs(elements) do
        if el.id then bufs[#bufs + 1] = el.id end
      end
      if #bufs > 0 then return bufs end
    end
  end
  return get_listed_bufs()
end

local function buf_nav(count)
  local bufs = get_visual_order_bufs()
  local cur  = vim.api.nvim_get_current_buf()
  for i, b in ipairs(bufs) do
    if b == cur then
      local target = bufs[i + count]
      if target then vim.api.nvim_set_current_buf(target) end
      return
    end
  end
end

local function close_buf(force)
  local ok, bufremove = pcall(require, "mini.bufremove")
  if ok then
    bufremove.delete(0, force)
  else
    vim.cmd(force and "bd!" or "bd")
  end
end

-- ─── general ─────────────────────────────────────────────────────────────────

map("n", "<leader>w", "<cmd>w<cr>", { desc = "Save" })
map("n", "<leader>q", "<cmd>confirm q<cr>", { desc = "Quit" })
map("n", "<leader>Q", "<cmd>confirm qall<cr>", { desc = "Quit all" })
map("n", "<C-S>", "<cmd>w!<cr>", { desc = "Force write" })
map("n", "<C-Q>", "<cmd>qa!<cr>", { desc = "Force quit all" })
map("n", "<leader>n", "<cmd>enew<cr>", { desc = "New File" })
map("n", "<leader>h", "<cmd>lua Snacks.dashboard()<cr>", { desc = "Home Screen" })

-- splits
map("n", "\\", "<cmd>split<cr>", { desc = "Horizontal Split" })
map("n", "|", "<cmd>vsplit<cr>", { desc = "Vertical Split" })

-- wrapped line movement
map("n", "j", "v:count == 0 ? 'gj' : 'j'", { expr = true, silent = true })
map("n", "k", "v:count == 0 ? 'gk' : 'k'", { expr = true, silent = true })

-- ─── buffers ─────────────────────────────────────────────────────────────────

map("n", "H", function() buf_nav(-1) end, { desc = "Previous buffer" })
map("n", "L", function() buf_nav(1) end, { desc = "Next buffer" })

map("n", "[b", function() buf_nav(-1) end, { desc = "Previous buffer" })
map("n", "]b", function() buf_nav(1) end, { desc = "Next buffer" })

map("n", "<b", "<cmd>BufferLineMovePrev<cr>", { desc = "Move buffer tab left" })
map("n", ">b", "<cmd>BufferLineMoveNext<cr>", { desc = "Move buffer tab right" })

map("n", "<leader>c", function() close_buf(false) end, { desc = "Close buffer" })
map("n", "<leader>C", function() close_buf(true) end, { desc = "Force close buffer" })

map("n", "<leader>bc", function()
  local cur = vim.api.nvim_get_current_buf()
  for _, b in ipairs(vim.api.nvim_list_bufs()) do
    if b ~= cur and vim.bo[b].buflisted then
      local ok, br = pcall(require, "mini.bufremove")
      if ok then br.delete(b, false) else vim.api.nvim_buf_delete(b, {}) end
    end
  end
end, { desc = "Close all buffers except current" })

map("n", "<leader>bC", function()
  for _, b in ipairs(vim.api.nvim_list_bufs()) do
    if vim.bo[b].buflisted then
      local ok, br = pcall(require, "mini.bufremove")
      if ok then br.delete(b, false) else vim.api.nvim_buf_delete(b, {}) end
    end
  end
end, { desc = "Close all buffers" })

map("n", "<leader>bl", function()
  local cur = vim.api.nvim_get_current_buf()
  local bufs = get_visual_order_bufs()
  for _, b in ipairs(bufs) do
    if b == cur then break end
    local ok, br = pcall(require, "mini.bufremove")
    if ok then br.delete(b, false) else vim.api.nvim_buf_delete(b, {}) end
  end
end, { desc = "Close all buffers to the left" })

map("n", "<leader>br", function()
  local cur   = vim.api.nvim_get_current_buf()
  local bufs  = get_visual_order_bufs()
  local found = false
  for _, b in ipairs(bufs) do
    if found then
      local ok, br = pcall(require, "mini.bufremove")
      if ok then br.delete(b, false) else vim.api.nvim_buf_delete(b, {}) end
    end
    if b == cur then found = true end
  end
end, { desc = "Close all buffers to the right" })

map("n", "<leader>bp", function() buf_nav(-1) end, { desc = "Previous buffer" })
map("n", "<leader>bd", function() close_buf(false) end, { desc = "Close buffer from tabline" })

map("n", "<leader>bb", "<cmd>Telescope buffers<cr>", { desc = "Select buffer from tabline" })
map("n", "<leader>b\\", "<cmd>split | Telescope buffers<cr>", { desc = "Horizontal split buffer from tabline" })
map("n", "<leader>b|", "<cmd>vsplit | Telescope buffers<cr>", { desc = "Vertical split buffer from tabline" })

-- buffer sort
map("n", "<leader>bse", "<cmd>Telescope buffers sort_lastused=false<cr>", { desc = "By extension" })
map("n", "<leader>bsi", "<cmd>Telescope buffers<cr>", { desc = "By buffer number" })
map("n", "<leader>bsm", "<cmd>Telescope buffers sort_lastused=true<cr>", { desc = "By modification" })
map("n", "<leader>bsp", "<cmd>Telescope buffers<cr>", { desc = "By full path" })
map("n", "<leader>bsr", "<cmd>Telescope buffers<cr>", { desc = "By relative path" })

-- ─── tabs ─────────────────────────────────────────────────────────────────────

map("n", "[t", "<cmd>tabprevious<cr>", { desc = "Previous tab" })
map("n", "]t", "<cmd>tabnext<cr>", { desc = "Next tab" })

-- ─── windows (smart-splits) ───────────────────────────────────────────────────

map("n", "<C-H>", function() require("smart-splits").move_cursor_left() end, { desc = "Move to left split" })
map("n", "<C-J>", function() require("smart-splits").move_cursor_down() end, { desc = "Move to below split" })
map("n", "<C-K>", function() require("smart-splits").move_cursor_up() end, { desc = "Move to above split" })
map("n", "<C-L>", function() require("smart-splits").move_cursor_right() end, { desc = "Move to right split" })

map("n", "<C-Up>", function() require("smart-splits").resize_up() end, { desc = "Resize split up" })
map("n", "<C-Down>", function() require("smart-splits").resize_down() end, { desc = "Resize split down" })
map("n", "<C-Left>", function() require("smart-splits").resize_left() end, { desc = "Resize split left" })
map("n", "<C-Right>", function() require("smart-splits").resize_right() end, { desc = "Resize split right" })

-- ─── terminal ─────────────────────────────────────────────────────────────────

map("n", "<C-'>", "<cmd>ToggleTerm<cr>", { desc = "Toggle terminal" })
map("n", "<F7>", "<cmd>ToggleTerm<cr>", { desc = "Toggle terminal" })
map("n", "<leader>tf", "<cmd>ToggleTerm direction=float<cr>", { desc = "ToggleTerm float" })
map("n", "<leader>th", "<cmd>ToggleTerm size=10 direction=horizontal<cr>", { desc = "ToggleTerm horizontal split" })
map("n", "<leader>tv", "<cmd>ToggleTerm size=80 direction=vertical<cr>", { desc = "ToggleTerm vertical split" })
map("n", "<leader>tn", function()
  local Terminal = require("toggleterm.terminal").Terminal
  Terminal:new({ cmd = "node", hidden = true }):toggle()
end, { desc = "ToggleTerm node" })
map("n", "<leader>tp", function()
  local Terminal = require("toggleterm.terminal").Terminal
  Terminal:new({ cmd = "python3", hidden = true }):toggle()
end, { desc = "ToggleTerm python" })

-- terminal mode: easier escape back to normal
map("t", "<Esc><Esc>", "<C-\\><C-N>", { desc = "Exit terminal mode" })

-- ─── comment ─────────────────────────────────────────────────────────────────

map("n", "<leader>/", function() require("Comment.api").toggle.linewise.current() end, { desc = "Toggle comment line" })
map("v", "<leader>/", "<esc><cmd>lua require('Comment.api').toggle.linewise(vim.fn.visualmode())<cr>",
  { desc = "Toggle comment for selection" })

-- ─── folds ───────────────────────────────────────────────────────────────────

map("n", "zR", function() vim.cmd "normal! zR" end, { desc = "Open all folds" })
map("n", "zM", function() vim.cmd "normal! zM" end, { desc = "Close all folds" })
map("n", "zr", function() vim.cmd "normal! zr" end, { desc = "Fold less" })
map("n", "zm", function() vim.cmd "normal! zm" end, { desc = "Fold more" })
map("n", "zp", function()
  local start = vim.fn.foldclosed "."
  if start == -1 then return end
  vim.cmd(start .. "," .. vim.fn.foldclosedend(".") .. "foldopen")
end, { desc = "Peek fold" })

-- ─── UI toggles ──────────────────────────────────────────────────────────────

map("n", "<leader>ua", function()
  local ok, ap = pcall(require, "nvim-autopairs")
  if not ok then return end
  if ap.state.disabled then ap.enable() else ap.disable() end
  vim.notify("Autopairs " .. (ap.state.disabled and "disabled" or "enabled"))
end, { desc = "Toggle autopairs" })

map("n", "<leader>ub", function()
  vim.o.background = vim.o.background == "dark" and "light" or "dark"
end, { desc = "Toggle background" })

map("n", "<leader>uc", function()
  vim.g.cmp_enabled = not vim.g.cmp_enabled
  vim.notify("Completion " .. (vim.g.cmp_enabled and "enabled" or "disabled"))
end, { desc = "Toggle autocompletion" })

map("n", "<leader>ud", function()
  local enabled = vim.diagnostic.is_enabled and vim.diagnostic.is_enabled()
  if enabled == nil then enabled = true end
  vim.diagnostic.enable(not enabled)
  vim.notify("Diagnostics " .. (enabled and "disabled" or "enabled"))
end, { desc = "Toggle diagnostics" })

map("n", "<leader>ug", function()
  if vim.wo.signcolumn == "no" then
    vim.wo.signcolumn = "yes"
  else
    vim.wo.signcolumn = "no"
  end
end, { desc = "Toggle signcolumn" })

map("n", "<leader>ui", function()
  local indent = vim.bo.shiftwidth
  vim.ui.input({ prompt = "New indent size: ", default = tostring(indent) }, function(val)
    local n = tonumber(val)
    if n then
      vim.bo.shiftwidth = n
      vim.bo.tabstop    = n
      vim.notify("Indent set to " .. n)
    end
  end)
end, { desc = "Change indent setting" })

map("n", "<leader>ul", function()
  vim.o.laststatus = vim.o.laststatus == 0 and 3 or 0
end, { desc = "Toggle statusline" })

map("n", "<leader>un", function()
  if vim.wo.number and vim.wo.relativenumber then
    vim.wo.relativenumber = false
  elseif vim.wo.number then
    vim.wo.number = false
  else
    vim.wo.number         = true
    vim.wo.relativenumber = true
  end
end, { desc = "Change line numbering" })

map("n", "<leader>uN", function()
  local ok, snacks = pcall(require, "snacks")
  if ok then snacks.notifier.hide() end
end, { desc = "Toggle Notifications" })

map("n", "<leader>up", function()
  vim.o.paste = not vim.o.paste
  vim.notify("Paste mode " .. (vim.o.paste and "on" or "off"))
end, { desc = "Toggle paste mode" })

map("n", "<leader>us", function()
  vim.wo.spell = not vim.wo.spell
  vim.notify("Spell " .. (vim.wo.spell and "enabled" or "disabled"))
end, { desc = "Toggle spellcheck" })

map("n", "<leader>uS", function()
  vim.wo.conceallevel = vim.wo.conceallevel == 0 and 2 or 0
end, { desc = "Toggle conceal" })

map("n", "<leader>ut", function()
  vim.o.showtabline = vim.o.showtabline == 0 and 2 or 0
end, { desc = "Toggle tabline" })

map("n", "<leader>uu", function()
  -- toggle URL highlight via todo-comments patterns
  vim.notify("URL highlight toggle not configured")
end, { desc = "Toggle URL highlight" })

map("n", "<leader>uw", function()
  vim.wo.wrap = not vim.wo.wrap
end, { desc = "Toggle wrap" })

map("n", "<leader>uy", function()
  if vim.bo.syntax == "" then
    vim.bo.syntax = "on"
  else
    vim.bo.syntax = ""
  end
end, { desc = "Toggle syntax highlighting" })

map("n", "<leader>uh", function()
  vim.wo.foldcolumn = vim.wo.foldcolumn == "0" and "1" or "0"
end, { desc = "Toggle foldcolumn" })

map("n", "<leader>uC", "<cmd>ColorizerToggle<cr>", { desc = "Toggle color highlight" })
map("n", "<leader>uD", function()
  local ok, snacks = pcall(require, "snacks")
  if ok then snacks.notifier.hide() end
end, { desc = "Dismiss notifications" })

-- ─── Mason / packages ─────────────────────────────────────────────────────────

map("n", "<leader>pm", "<cmd>Mason<cr>", { desc = "Mason Installer" })
map("n", "<leader>pM", "<cmd>MasonUpdateAll<cr>", { desc = "Mason Update" })
map("n", "<leader>pi", "<cmd>Lazy install<cr>", { desc = "Plugins Install" })
map("n", "<leader>ps", "<cmd>Lazy<cr>", { desc = "Plugins Status" })
map("n", "<leader>pS", "<cmd>Lazy sync<cr>", { desc = "Plugins Sync" })
map("n", "<leader>pu", "<cmd>Lazy check<cr>", { desc = "Plugins Check Updates" })
map("n", "<leader>pU", "<cmd>Lazy update<cr>", { desc = "Plugins Update" })

-- ─── visual indent ───────────────────────────────────────────────────────────

map("x", "<Tab>", ">gv", { desc = "Indent line" })
map("x", "<S-Tab>", "<gv", { desc = "Unindent line" })
