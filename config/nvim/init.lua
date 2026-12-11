require("config.lazy")
require("themes.custom")

vim.opt.termguicolors = true
vim.opt.background = "dark"
vim.opt.number = true
vim.opt.mouse = "a"

vim.opt.expandtab = true
vim.opt.shiftwidth = 4
vim.opt.tabstop = 4
vim.opt.smartindent = true

vim.opt.cursorline = true
vim.opt.cursorlineopt = "number"
vim.opt.signcolumn = "yes"
vim.opt.wrap = false
vim.opt.scrolloff = 8
vim.opt.sidescrolloff = 8
vim.opt.listchars = { trail = "·", nbsp = "␣" }
vim.opt.autoindent = true

vim.opt.ignorecase = true
vim.opt.smartcase = true
vim.opt.incsearch = true
vim.opt.hlsearch = true

vim.opt.laststatus = 3
vim.opt.cmdheight = 0
vim.opt.splitright = true
vim.opt.splitbelow = true
vim.opt.showmode = false
vim.opt.fillchars = {
	eob = " ",
	fold = " ",
	vert = "│",
	diff = "╱",
	msgsep = "─",
}

vim.opt.completeopt = { "menu", "menuone", "noselect" }

vim.opt.undofile = true
vim.opt.swapfile = false
vim.opt.backup = false
vim.opt.clipboard = "unnamedplus"
