vim.opt.termguicolors = true
vim.g.mapleader = " "
vim.g.maplocalleader = "\\"
vim.g.have_nerd_font = true
vim.opt.number = false
vim.opt.signcolumn = "yes"
vim.opt.mouse = "a"
vim.opt.wrap = false
vim.opt.showmode = false
vim.opt.undofile = true
vim.opt.breakindent = true
vim.opt.ignorecase = true
vim.opt.smartcase = true
-- vim.opt.list = false
-- vim.opt.listchars = {
--     tab = "» ",
--     trail = "·",
--     nbsp = "␣",
-- }
vim.opt.cursorline = true
vim.opt.scrolloff = 20
vim.opt.confirm = true
vim.opt.autoindent = true
vim.opt.backspace = "indent,eol,start"
vim.opt.swapfile = false
vim.opt.expandtab = true
vim.opt.tabstop = 4
vim.opt.shiftwidth = 4
vim.opt.winborder = "rounded"
vim.opt.cmdheight = 0
vim.opt.linespace = 0
vim.opt.titlestring = "nvim"
vim.opt.laststatus = 0
vim.opt.splitbelow = true

vim.filetype.add({ extension = { tf = "terraform" } })
