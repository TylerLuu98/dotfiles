return {
  {
    "Civitasv/cmake-tools.nvim",
    lazy = true,
    init = function()
      local loaded = false
      local function check()
        local cwd = vim.uv.cwd()
        if vim.fn.filereadable(cwd .. "/CMakeLists.txt") == 1 then
          require("lazy").load({ plugins = { "cmake-tools.nvim" } })
          loaded = true
        end
      end
      check()
      vim.api.nvim_create_autocmd("DirChanged", {
        callback = function()
          if not loaded then
            check()
          end
        end,
      })
    end,
    opts = function()
      -- Prefer codelldb if installed by Mason, otherwise fall back to system lldb-dap
      local has_codelldb = vim.fn.executable(vim.fn.stdpath("data") .. "/mason/bin/codelldb") == 1
      local dap_type = has_codelldb and "codelldb" or "lldb"

      return {
        cmake_command = "cmake",
        ctest_command = "ctest",
        cmake_regenerate_on_save = true,
        cmake_generate_options = { "-DCMAKE_EXPORT_COMPILE_COMMANDS=1" },
        cmake_build_options = { "-j" },
        cmake_build_directory = "build/${variant:buildType}",
        cmake_soft_link_compile_commands = true,
        cmake_compile_commands_from_lsp = false,
        cmake_dap_configuration = {
          name = "cpp",
          type = dap_type,
          request = "launch",
          stopOnEntry = false,
          runInTerminal = true,
          console = "integratedTerminal",
        },
        cmake_executor = {
          name = "overseer",
          opts = {},
        },
        cmake_runner = {
          name = "overseer",
          opts = {},
        },
        cmake_notifications = {
          runner = { enabled = true },
          executor = { enabled = true },
        },
      }
    end,
    keys = {
      { "<leader>mg", "<cmd>CMakeGenerate<cr>", desc = "CMake Generate" },
      { "<leader>mb", "<cmd>CMakeBuild<cr>", desc = "CMake Build" },
      { "<leader>mr", "<cmd>CMakeRun<cr>", desc = "CMake Run" },
      { "<leader>md", "<cmd>CMakeDebug<cr>", desc = "CMake Debug" },
      { "<leader>mt", "<cmd>CMakeRunTest<cr>", desc = "CMake Run Tests (CTest)" },
      { "<leader>ms", "<cmd>CMakeSelectBuildType<cr>", desc = "CMake Select Build Type" },
      { "<leader>mT", "<cmd>CMakeSelectBuildTarget<cr>", desc = "CMake Select Build Target" },
      { "<leader>ml", "<cmd>CMakeSelectLaunchTarget<cr>", desc = "CMake Select Launch Target" },
      { "<leader>mp", "<cmd>CMakeSelectConfigurePreset<cr>", desc = "CMake Select Configure Preset" },
      { "<leader>mc", "<cmd>CMakeClean<cr>", desc = "CMake Clean" },
      { "<leader>mq", "<cmd>CMakeStopRunner<cr>", desc = "CMake Stop Runner" },
    },
  },
}
