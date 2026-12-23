return {
  {
    "neovim/nvim-lspconfig",
    config = function()
      -- Define the yamlls config
      vim.lsp.config("yamlls", {
        settings = {
          yaml = {
            keyOrdering = false,
            format = { enable = true },
            validate = true,
            schemas = {
              ["https://json.schemastore.org/github-workflow.json"] = "/.github/workflows/*",
              ["https://json.schemastore.org/github-action.json"] = "/action.yaml",
              ["https://json.schemastore.org/kubernetes.json"] = "/*.k8s.yaml",
            },
          },
        },
      })

      -- Enable the server
      vim.lsp.enable("yamlls")
    end,
  },
}
