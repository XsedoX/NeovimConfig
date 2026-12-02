return {
  {
    "nvim-neotest/neotest",
    enabled = function()
      return LazyVim.has_extra("lang.java")
    end,
    dependencies = {
      "rcasia/neotest-java",
    },
    opts = {
      adapters = {
        ["neotest-java"] = {},
      },
    },
  },
}
