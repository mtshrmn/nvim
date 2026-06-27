local opt            = vim.opt

vim.g.mapleader      = " "
vim.g.maplocalleader = " "

-- appearance
opt.cursorline       = false
opt.number           = true
opt.relativenumber   = true
opt.signcolumn       = "yes"
opt.showmode         = false -- heirline handles this
opt.cmdheight        = 1
opt.pumheight        = 10    -- completion popup max height
opt.scrolloff        = 8
opt.sidescrolloff    = 8
opt.wrap             = false
opt.colorcolumn      = ""
opt.termguicolors    = true
opt.conceallevel     = 0

-- folds (no ufo, just native)
opt.foldcolumn       = "1"
opt.foldlevel        = 99
opt.foldlevelstart   = 99
opt.foldenable       = false

-- splits
opt.splitbelow       = true
opt.splitright       = true

-- search
opt.ignorecase       = true
opt.smartcase        = true
opt.hlsearch         = true
opt.incsearch        = true

-- tabs / indent
opt.tabstop          = 2
opt.shiftwidth       = 2
opt.expandtab        = true
opt.smartindent      = true
opt.autoindent       = true

-- files
opt.swapfile         = false
opt.backup           = false
opt.undofile         = true
opt.undodir          = vim.fn.stdpath "data" .. "/undodir"
opt.autoread         = true

-- behaviour
opt.mouse            = "a"
opt.clipboard        = "unnamedplus"
opt.updatetime       = 250
opt.timeoutlen       = 300
opt.completeopt      = { "menuone", "noselect" }
opt.shortmess:append "c"
opt.iskeyword:append "-"

-- whitespace display
opt.list = false
opt.listchars = { tab = "→ ", trail = "·", nbsp = "␣" }

-- netrw (we use neo-tree instead)
vim.g.loaded_netrw = 1
vim.g.loaded_netrwPlugin = 1

-- icons
vim.g.icons_enabled = true

-- buffer
opt.showtabline = 2
opt.laststatus = 0
opt.cmdheight = 0
opt.fillchars = { eob = " " }
