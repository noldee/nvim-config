-- Numbers
vim.opt.number = true
vim.opt.relativenumber = true

-- Indentation
vim.opt.expandtab = false
vim.opt.tabstop = 7
vim.opt.shiftwidth = 7

-- Appearance
vim.opt.wrap = true
vim.opt.linebreak = true
vim.opt.cursorline = true
vim.opt.scrolloff = 11

-- Search
vim.opt.ignorecase = true
vim.opt.smartcase = true

-- Editing
vim.opt.formatoptions:remove({ "r", "o" })
