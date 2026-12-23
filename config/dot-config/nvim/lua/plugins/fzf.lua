return {
  "ibhagwan/fzf-lua",
  dependencies = { "nvim-tree/nvim-web-devicons" },
  cmd = "FzfLua",
  keys = {
    { "<leader>ff", "<cmd>FzfLua files<cr>", desc = "Find a file" },
    { "<leader>fg", "<cmd>FzfLua live_grep<cr>", desc = "Search text in the project" },
    { "<leader>fb", "<cmd>FzfLua buffers<cr>", desc = "Switch between open files" },
    { "<leader>fd", "<cmd>FzfLua diagnostics_workspace<cr>", desc = "List errors and warnings" },
    { "<leader>?", "<cmd>FzfLua keymaps<cr>", desc = "Search all shortcuts" },
  },
  opts = {},
}
