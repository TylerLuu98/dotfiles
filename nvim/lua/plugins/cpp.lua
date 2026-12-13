return {
  -- Treesitter: ensure all C/C++ and systems programming parsers are installed
  {
    "nvim-treesitter/nvim-treesitter",
    lazy = true,
    opts = {
      ensure_installed = {
        "asm",
        "bash",
        "c",
        "cmake",
        "cpp",
        "diff",
        "doxygen",
        "gitcommit",
        "json",
        "lua",
        "make",
        "markdown",
        "ninja",
        "toml",
        "yaml",
      },
    },
  },

  -- LSP: professional clangd configuration using system clangd
  {
    "neovim/nvim-lspconfig",
    lazy = true,
    opts = {
      inlay_hints = {
        enabled = true,
      },
      servers = {
        clangd = {
          -- Use system clangd (already installed at /usr/bin/clangd)
          mason = false,
          cmd = {
            "clangd",
            "--background-index",
            "--clang-tidy",
            "--header-insertion=iwyu",
            "--completion-style=detailed",
            "--function-arg-placeholders",
            "--fallback-style=llvm",
            "--all-scopes-completion",
            "--pch-storage=memory",
            "--malloc-trim",
            "--query-driver=/usr/bin/g++,/usr/bin/clang++,/usr/bin/gcc,/usr/bin/clang",
          },
          init_options = {
            usePlaceholders = true,
            completeUnimported = true,
            clangdFileStatus = true,
          },
          capabilities = {
            offsetEncoding = { "utf-16" },
          },
          keys = {
            { "<leader>ch", "<cmd>LspClangdSwitchSourceHeader<cr>", desc = "Switch Source/Header (C/C++)" },
          },
        },
      },
    },
  },

  -- clangd_extensions: AST, Type Hierarchy, Symbol Info, Memory Usage
  {
    "p00f/clangd_extensions.nvim",
    lazy = true,
    opts = {
      inlay_hints = {
        inline = false,
      },
      ast = {
        role_icons = {
          type = "",
          declaration = "",
          expression = "shadow",
          specifier = "",
          statement = "",
          ["template argument"] = "",
        },
        kind_icons = {
          Compound = "",
          Recovery = "",
          TranslationUnit = "",
          PackExpansion = "",
          TemplateTypeParm = "",
          TemplateTemplateParm = "",
          TemplateParamObject = "",
        },
      },
    },
    keys = {
      { "<leader>cA", "<cmd>ClangdAST<cr>", desc = "Clangd AST" },
      { "<leader>cH", "<cmd>ClangdTypeHierarchy<cr>", desc = "Clangd Type Hierarchy" },
      { "<leader>cM", "<cmd>ClangdMemoryUsage<cr>", desc = "Clangd Memory Usage" },
      { "<leader>cS", "<cmd>ClangdSymbolInfo<cr>", desc = "Clangd Symbol Info" },
    },
  },

  -- Formatting: clang-format for C/C++ (respects project .clang-format)
  {
    "stevearc/conform.nvim",
    lazy = true,
    opts = {
      formatters_by_ft = {
        c = { "clang-format" },
        cpp = { "clang-format" },
        objc = { "clang-format" },
        objcpp = { "clang-format" },
        cuda = { "clang-format" },
      },
    },
  },
}
