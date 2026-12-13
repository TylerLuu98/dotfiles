-- Keymaps are automatically loaded on the VeryLazy event
-- Default keymaps that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/keymaps.lua

local map = vim.keymap.set

-- Helper to compile and run a single C/C++ file in a floating terminal
local function compile_and_run_single_file(with_sanitizers)
  local ft = vim.bo.filetype
  if ft ~= "cpp" and ft ~= "c" then
    vim.notify("Not a C/C++ file", vim.log.levels.WARN)
    return
  end

  vim.cmd("write")

  local file = vim.fn.expand("%:p")
  local out = vim.fn.expand("%:p:r") .. (with_sanitizers and "_asan" or "")
  local compiler = ft == "cpp" and "g++" or "gcc"
  local std = ft == "cpp" and "-std=c++23" or "-std=c23"
  local flags = with_sanitizers
      and "-g -O1 -Wall -Wextra -Wpedantic -fsanitize=address,undefined -fno-omit-frame-pointer"
    or "-O2 -Wall -Wextra -Wpedantic -g"

  local cmd = string.format(
    "%s %s %s %s -o %s && %s; echo ''; read -n 1 -s -r -p 'Press any key to close...'",
    compiler,
    std,
    flags,
    vim.fn.shellescape(file),
    vim.fn.shellescape(out),
    vim.fn.shellescape(out)
  )

  Snacks.terminal.open({ "bash", "-c", cmd }, {
    win = {
      position = "float",
      border = "rounded",
      width = 0.8,
      height = 0.75,
    },
  })
end

-- Quick single-file C/C++ compile & run
map("n", "<leader>cr", function()
  compile_and_run_single_file(false)
end, { desc = "C/C++ Compile & Run (Single File)" })

map("n", "<leader>cR", function()
  compile_and_run_single_file(true)
end, { desc = "C/C++ Compile & Run with ASan/UBSan" })

-- Compile & run all C/C++ source files in the current file's directory
map("n", "<leader>cb", function()
  local dir = vim.fn.expand("%:p:h")
  if dir == "" then
    dir = vim.fn.getcwd()
  end

  vim.cmd("wall")

  local cpp_files = vim.fn.globpath(dir, "*.cpp", false, true)
  local c_files = vim.fn.globpath(dir, "*.c", false, true)

  local compiler, std, pattern
  if #cpp_files > 0 then
    compiler = "g++"
    std = "-std=c++23"
    pattern = "*.cpp"
  elseif #c_files > 0 then
    compiler = "gcc"
    std = "-std=c23"
    pattern = "*.c"
  else
    vim.notify("No .cpp or .c files found in " .. dir, vim.log.levels.WARN)
    return
  end

  local cmd = string.format(
    "cd %s && %s %s -O2 -Wall -Wextra -g %s -o main && ./main; echo ''; read -n 1 -s -r -p 'Press any key to close...'",
    vim.fn.shellescape(dir),
    compiler,
    std,
    pattern
  )

  Snacks.terminal.open({ "bash", "-c", cmd }, {
    win = {
      position = "float",
      border = "rounded",
      width = 0.8,
      height = 0.75,
    },
  })
end, { desc = "C/C++ Compile & Run All in Dir" })

-- IDE-style debugging function keys (alongside LazyVim's <leader>d* mappings)
map("n", "<F5>", function()
  require("dap").continue()
end, { desc = "Debug: Start / Continue" })

map("n", "<S-F5>", function()
  require("dap").terminate()
end, { desc = "Debug: Terminate" })

map("n", "<F9>", function()
  require("dap").toggle_breakpoint()
end, { desc = "Debug: Toggle Breakpoint" })

map("n", "<F10>", function()
  require("dap").step_over()
end, { desc = "Debug: Step Over" })

map("n", "<F11>", function()
  require("dap").step_into()
end, { desc = "Debug: Step Into" })

map("n", "<S-F11>", function()
  require("dap").step_out()
end, { desc = "Debug: Step Out" })
