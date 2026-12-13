return {
  {
    "mfussenegger/nvim-dap",
    lazy = true,
    optional = true,
    opts = function()
      local dap = require("dap")

      -- 1. System LLDB DAP (/usr/bin/lldb-dap) — works immediately out of the box
      if vim.fn.executable("lldb-dap") == 1 then
        dap.adapters.lldb = {
          type = "executable",
          command = vim.fn.exepath("lldb-dap"),
          name = "lldb",
        }
      end

      -- 2. System GDB native DAP (GDB >= 14 supports --interpreter=dap)
      if vim.fn.executable("gdb") == 1 then
        dap.adapters.gdb = {
          type = "executable",
          command = "gdb",
          args = { "--interpreter=dap", "--eval-command", "set print pretty on" },
        }
      end

      -- Choose preferred default adapter: codelldb (Mason) -> lldb-dap -> gdb
      local has_codelldb = vim.fn.executable(vim.fn.stdpath("data") .. "/mason/bin/codelldb") == 1
      local default_adapter = has_codelldb and "codelldb"
        or (vim.fn.executable("lldb-dap") == 1 and "lldb" or "gdb")

      local function pick_executable()
        local default_path = vim.fn.getcwd() .. "/"
        -- If a single-file binary matching current file exists, pre-fill it
        local current_bin = vim.fn.expand("%:p:r")
        if current_bin ~= "" and vim.fn.executable(current_bin) == 1 then
          default_path = current_bin
        elseif vim.fn.isdirectory(vim.fn.getcwd() .. "/build") == 1 then
          default_path = vim.fn.getcwd() .. "/build/"
        end
        return vim.fn.input("Path to executable: ", default_path, "file")
      end

      local cpp_configs = {
        {
          type = default_adapter,
          request = "launch",
          name = "Launch executable (" .. default_adapter .. ")",
          program = pick_executable,
          cwd = "${workspaceFolder}",
          stopOnEntry = false,
          args = {},
        },
        {
          type = default_adapter,
          request = "launch",
          name = "Launch executable with arguments (" .. default_adapter .. ")",
          program = pick_executable,
          cwd = "${workspaceFolder}",
          stopOnEntry = false,
          args = function()
            local args_str = vim.fn.input("Arguments: ")
            return vim.split(args_str, " +", { trimempty = true })
          end,
        },
        {
          type = default_adapter,
          request = "attach",
          name = "Attach to process (" .. default_adapter .. ")",
          pid = require("dap.utils").pick_process,
          cwd = "${workspaceFolder}",
        },
      }

      -- Also expose GDB explicitly if user prefers GDB over LLDB/CodeLLDB
      if default_adapter ~= "gdb" and vim.fn.executable("gdb") == 1 then
        table.insert(cpp_configs, {
          type = "gdb",
          request = "launch",
          name = "Launch executable (GDB)",
          program = pick_executable,
          cwd = "${workspaceFolder}",
          stopAtBeginningOfMainSubprogram = false,
        })
      end

      for _, lang in ipairs({ "c", "cpp" }) do
        dap.configurations[lang] = cpp_configs
      end
    end,
  },

  -- Inline variable values while debugging
  {
    "theHamsta/nvim-dap-virtual-text",
    lazy = true,
    optional = true,
    opts = {
      commented = true,
    },
  },
}
