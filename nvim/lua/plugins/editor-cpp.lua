return {
  -- Register <leader>m group in which-key for CMake / Build commands
  {
    "folke/which-key.nvim",
    lazy = true,
    opts = {
      spec = {
        { "<leader>m", group = "cmake/build", icon = { icon = " ", color = "cyan" } },
      },
    },
  },

  -- Enable live function signature help in blink.cmp (essential for C++ overloads & templates)
  {
    "saghen/blink.cmp",
    lazy = true,
    opts = {
      signature = {
        enabled = true,
      },
      completion = {
        documentation = {
          auto_show = true,
          auto_show_delay_ms = 150,
        },
      },
    },
  },

  -- Doxygen comment generation for C/C++ (<leader>cn)
  {
    "danymat/neogen",
    lazy = true,
    optional = true,
    opts = {
      languages = {
        c = { template = { annotation_convention = "doxygen" } },
        cpp = { template = { annotation_convention = "doxygen" } },
      },
    },
  },

  -- GitSigns: subtle inline blame toggle for team C++ codebases
  {
    "lewis6991/gitsigns.nvim",
    lazy = true,
    opts = {
      current_line_blame = false,
      current_line_blame_opts = {
        delay = 400,
      },
    },
    keys = {
      { "<leader>ghB", "<cmd>Gitsigns toggle_current_line_blame<cr>", desc = "Toggle Inline Git Blame" },
    },
  },
}
