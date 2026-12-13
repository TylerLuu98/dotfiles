-- Autocmds are automatically loaded on the VeryLazy event
-- Default autocmds that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/autocmds.lua

local function augroup(name)
  return vim.api.nvim_create_augroup("cpp_dev_" .. name, { clear = true })
end

-- C / C++ buffer-local settings
vim.api.nvim_create_autocmd("FileType", {
  group = augroup("cpp_settings"),
  pattern = { "c", "cpp", "objc", "objcpp", "cuda", "proto" },
  callback = function(event)
    vim.opt_local.tabstop = 4
    vim.opt_local.shiftwidth = 4
    vim.opt_local.softtabstop = 4
    vim.opt_local.expandtab = true
    vim.opt_local.colorcolumn = "100"
    vim.opt_local.commentstring = "// %s"
    -- Do not auto-insert comment leader when opening a new line with o/O
    vim.opt_local.formatoptions:remove({ "o" })

    -- Quick switch between header (.h/.hpp) and source (.cpp/.cc) with Alt+o
    vim.keymap.set("n", "<A-o>", "<cmd>LspClangdSwitchSourceHeader<cr>", {
      buffer = event.buf,
      desc = "Switch Source/Header (C/C++)",
    })
  end,
})

-- Makefiles require literal tabs
vim.api.nvim_create_autocmd("FileType", {
  group = augroup("make_settings"),
  pattern = { "make" },
  callback = function()
    vim.opt_local.expandtab = false
    vim.opt_local.tabstop = 4
    vim.opt_local.shiftwidth = 4
  end,
})

-- CMake files use 2-space indentation by convention
vim.api.nvim_create_autocmd("FileType", {
  group = augroup("cmake_settings"),
  pattern = { "cmake" },
  callback = function()
    vim.opt_local.expandtab = true
    vim.opt_local.tabstop = 2
    vim.opt_local.shiftwidth = 2
  end,
})

-- Automatically add `#pragma once` when creating a new C/C++ header file
vim.api.nvim_create_autocmd("BufNewFile", {
  group = augroup("cpp_header_template"),
  pattern = { "*.h", "*.hpp", "*.hh", "*.hxx" },
  callback = function()
    if vim.api.nvim_buf_line_count(0) == 1 and vim.api.nvim_buf_get_lines(0, 0, 1, false)[1] == "" then
      vim.api.nvim_buf_set_lines(0, 0, -1, false, { "#pragma once", "", "" })
      vim.api.nvim_win_set_cursor(0, { 3, 0 })
    end
  end,
})
