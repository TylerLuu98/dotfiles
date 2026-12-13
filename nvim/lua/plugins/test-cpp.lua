return {
  -- GoogleTest integration for Neotest
  {
    "alfaix/neotest-gtest",
    lazy = true,
    dependencies = {
      "nvim-neotest/neotest",
    },
  },
  {
    "nvim-neotest/neotest",
    lazy = true,
    optional = true,
    opts = {
      adapters = {
        ["neotest-gtest"] = {},
      },
    },
  },
}
