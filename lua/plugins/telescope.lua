return {
  "nvim-telescope/telescope.nvim",
  cmd = "Telescope",
  dependencies = {
    "nvim-lua/plenary.nvim",
    "nvim-telescope/telescope-ui-select.nvim",
    {
      "nvim-telescope/telescope-fzf-native.nvim",
      build = "make",
      cond = function()
        return vim.fn.executable("make") == 1
      end,
    },
  },
  keys = {
    { "<leader>ff", "<cmd>Telescope find_files<cr>", desc = "Buscar archivos" },
    { "<leader>fg", "<cmd>Telescope live_grep<cr>", desc = "Buscar texto (ripgrep)" },
    { "<leader>fb", "<cmd>Telescope buffers<cr>", desc = "Buffers abiertos" },
    { "<leader>fh", "<cmd>Telescope help_tags<cr>", desc = "Ayuda de Neovim" },
    { "<leader>fd", "<cmd>Telescope diagnostics<cr>", desc = "Diagnósticos" },
    { "<leader>fr", "<cmd>Telescope oldfiles<cr>", desc = "Archivos recientes" },
    { "<leader>fs", "<cmd>Telescope lsp_document_symbols<cr>", desc = "Símbolos del archivo" },
    { "<leader><leader>", "<cmd>Telescope buffers<cr>", desc = "Cambiar de buffer" },
  },
  config = function()
    local telescope = require("telescope")
    telescope.setup({
      defaults = {
        path_display = { "truncate" },
      },
      extensions = {
        ["ui-select"] = {
          require("telescope.themes").get_dropdown({}),
        },
      },
    })

    pcall(telescope.load_extension, "fzf")
    pcall(telescope.load_extension, "ui-select")
  end,
}
