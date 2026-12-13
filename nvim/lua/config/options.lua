-- Options are automatically loaded before lazy.nvim startup
-- Default options that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/options.lua

local opt = vim.opt

-- Indentation defaults (project .editorconfig / .clang-format will override automatically)
opt.tabstop = 4
opt.shiftwidth = 4
opt.softtabstop = 4
opt.expandtab = true

-- Professional C/C++ indentation rules:
-- g0: access specifiers (public/private/protected) aligned with class
-- :0: case labels aligned with switch
-- N-s: do not indent inside namespaces
-- (0,W4: clean alignment for multiline function calls/templates
opt.cinoptions = "g0,:0,N-s,(0,W4"

-- Editor ergonomics
opt.scrolloff = 8
opt.sidescrolloff = 8
opt.wrap = false
opt.swapfile = false
opt.undofile = true
opt.updatetime = 200
opt.signcolumn = "yes"
opt.splitright = true
opt.splitbelow = true

-- Diagnostics & completion
opt.pumheight = 15
opt.completeopt = "menu,menuone,noselect"

-- Autoformat on save (toggle anytime with <leader>uf)
vim.g.autoformat = true
