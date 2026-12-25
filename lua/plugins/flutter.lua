return {
  "nvim-flutter/flutter-tools.nvim",
  ft = "dart",
  dependencies = {
    "nvim-lua/plenary.nvim",
  },
  keys = {
    { "<leader>Fr", "<cmd>FlutterRun<cr>", ft = "dart", desc = "Flutter: Run" },
    { "<leader>Fq", "<cmd>FlutterQuit<cr>", ft = "dart", desc = "Flutter: Quit" },
    { "<leader>FR", "<cmd>FlutterRestart<cr>", ft = "dart", desc = "Flutter: Hot Restart" },
    { "<leader>Fd", "<cmd>FlutterDevices<cr>", ft = "dart", desc = "Flutter: Dispositivos" },
    { "<leader>Fo", "<cmd>FlutterOutlineToggle<cr>", ft = "dart", desc = "Flutter: Outline" },
  },
  config = function()
    local capabilities = vim.lsp.protocol.make_client_capabilities()
    local ok_cmp, cmp_lsp = pcall(require, "cmp_nvim_lsp")
    if ok_cmp then
      capabilities = cmp_lsp.default_capabilities(capabilities)
    end

    require("flutter-tools").setup({
      widget_guides = { enabled = true },
      lsp = {
        capabilities = capabilities,
      },
    })
  end,
}
