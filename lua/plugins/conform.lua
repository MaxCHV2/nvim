return {
  "stevearc/conform.nvim",
  event = { "BufWritePre" },
  cmd = { "ConformInfo" },
  keys = {
    {
      "<space>f",
      function()
        require("conform").format({ async = true, lsp_format = "fallback" })
      end,
      mode = { "n", "v" },
      desc = "Formatear buffer",
    },
  },
  opts = {
    formatters_by_ft = {
      lua = { "stylua" },
      kotlin = { "ktlint" },
      python = { "black" },
      c = { "clang-format" },
      cpp = { "clang-format" },
      dart = { "dart_format" },
    },
    default_format_opts = {
      lsp_format = "fallback",
    },
  },
}
