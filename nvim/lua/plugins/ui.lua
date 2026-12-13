return {
  -- Catppuccin Mocha with transparent background to blend seamlessly with terminal
  {
    "catppuccin/nvim",
    name = "catppuccin",
    priority = 1000,
    opts = {
      flavour = "mocha",
      transparent_background = true,
      float = {
        transparent = true,
        solid = false,
      },
      term_colors = true,
      dim_inactive = {
        enabled = false,
      },
      integrations = {
        blink_cmp = true,
        dap = true,
        dap_ui = true,
        flash = true,
        gitsigns = true,
        mason = true,
        neotest = true,
        noice = true,
        snacks = true,
        treesitter = true,
        trouble = true,
        which_key = true,
      },
    },
  },

  -- Set Catppuccin Mocha as the default LazyVim colorscheme
  {
    "LazyVim/LazyVim",
    opts = {
      colorscheme = "catppuccin-mocha",
    },
  },

  -- Disable animations & smooth scrolling in snacks.nvim for instant terminal responsiveness
  {
    "folke/snacks.nvim",
    opts = {
      animate = { enabled = false },
      scroll = { enabled = false },
      indent = {
        animate = { enabled = false },
      },
    },
  },

  -- Clean terminal-friendly statusline
  {
    "nvim-lualine/lualine.nvim",
    lazy = true,
    opts = {
      options = {
        theme = "catppuccin-mocha",
        component_separators = { left = "│", right = "│" },
        section_separators = { left = "", right = "" },
      },
    },
  },
}
