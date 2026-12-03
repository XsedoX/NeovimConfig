return {
  {
    "nvim-neotest/neotest",
    opts = function(_, opts)
  if LazyVim.has_extra("lang.java") then
    opts.adapters = opts.adapters or {}
    opts.adapters["neotest-java"] = {}
  end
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
