return {
  recommended = function()
    return LazyVim.extras.wants({
      ft = { "cs", "vb", "fsharp", "razor" },
      root = { "*.sln", "*.slnx", "*.csproj", "*.fsproj", "function.json", "paket.dependencies", "paket.lock" },
    })
  end,
  {
    "nvim-treesitter/nvim-treesitter",
    opts = { ensure_installed = { "c_sharp", "fsharp", "razor" } },
  },
  {
    "mason-org/mason.nvim",
    opts = function(_, opts)
      opts.registries = opts.registries or { "github:mason-org/mason-registry" }
      if not vim.tbl_contains(opts.registries, "github:Crashdummyy/mason-registry") then
        table.insert(opts.registries, "github:Crashdummyy/mason-registry")
      end
      opts.ensure_installed = opts.ensure_installed or {}
      vim.list_extend(opts.ensure_installed, { "roslyn", "netcoredbg", "html-lsp" })
    end,
  },
  { "seblyng/roslyn.nvim", ft = { "cs", "razor" }, opts = {} },
  {
    "neovim/nvim-lspconfig",
    opts = {
      servers = {
        html = {}, -- roslyn.nvim forwards Razor HTML requests to this client
        roslyn = {
          cmd_env = { ROSLYN_LANGUAGE_SERVER_DAEMON_KEEPALIVE = "0" },
          settings = {
            ["csharp|inlay_hints"] = {
              csharp_enable_inlay_hints_for_implicit_object_creation = true,
              csharp_enable_inlay_hints_for_implicit_variable_types = true,
            },
            ["csharp|code_lens"] = {
              dotnet_enable_references_code_lens = true,
              dotnet_enable_tests_code_lens = true,
            },
            ["csharp|background_analysis"] = {
              dotnet_compiler_diagnostics_scope = "fullSolution",  -- build errors in every file
              dotnet_analyzer_diagnostics_scope = "fullSolution",  -- analyzer warnings in every file
            },
          },
        },
      },
    },
  },
  {
    "mfussenegger/nvim-dap",
    optional = true,
    opts = function()
      local dap = require("dap")
      dap.adapters.coreclr = dap.adapters.coreclr or {
        type = "executable",
        command = vim.fn.exepath("netcoredbg"),
        args = { "--interpreter=vscode" },
        options = { detached = false },
      }
      for _, lang in ipairs({ "cs", "fsharp", "vb" }) do
        dap.configurations[lang] = dap.configurations[lang] or {
          {
            type = "coreclr",
            name = "Launch file",
            request = "launch",
            program = function()
              return vim.fn.input("Path to dll: ", vim.fn.getcwd() .. "/", "file")
            end,
            cwd = "${workspaceFolder}",
          },
        }
      end
    end,
  },
  {
    "nvim-neotest/neotest",
    optional = true,
    dependencies = { "Issafalcon/neotest-dotnet" },
    opts = { adapters = { ["neotest-dotnet"] = {} } },
  },
}
