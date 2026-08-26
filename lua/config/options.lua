-- Options are automatically loaded before lazy.nvim startup
-- Default options that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/options.lua
-- Add any additional options here

vim.opt.tabstop = 4
vim.opt.shiftwidth = 4
vim.opt.softtabstop = 4
vim.opt.expandtab = true
vim.opt.listchars:append({ trail = " " })
vim.g.neovide_font_ligatures = false

-- Disable auto-commenting next line on Enter or o/O
vim.opt.formatoptions:remove({ "c", "r", "o" })

-- Smooth horizontal scrolling
vim.opt.wrap = false
vim.opt.sidescroll = 1
vim.opt.sidescrolloff = 8
vim.opt.mousescroll = "ver:3,hor:6"

-- Always show bufferline at the top even with a single file
vim.opt.showtabline = 2

