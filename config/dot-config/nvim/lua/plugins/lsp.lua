-- Language servers, and the program each one needs. A server is only turned on
-- if its program is installed, so removing one from the Brewfile is safe.
local servers = {
  bashls = "bash-language-server",
  cssls = "vscode-css-language-server",
  docker_language_server = "docker-language-server",
  eslint = "vscode-eslint-language-server",
  gopls = "gopls",
  helm_ls = "helm_ls",
  html = "vscode-html-language-server",
  jsonls = "vscode-json-language-server",
  lua_ls = "lua-language-server",
  pyright = "pyright-langserver",
  roslyn_ls = "roslyn-language-server", -- .NET, see the README
  ruff = "ruff",
  rust_analyzer = "rust-analyzer",
  terraformls = "terraform-ls",
  tombi = "tombi",
  tsc = "tsc", -- TypeScript 7 and later include a server
  yamlls = "yaml-language-server",
}

return {
  {
    "neovim/nvim-lspconfig",
    config = function()
      -- .NET tools are not on PATH by default, and need to find Homebrew's .NET
      vim.env.PATH = vim.env.PATH .. ":" .. vim.fn.expand("~/.dotnet/tools")
      if not vim.env.DOTNET_ROOT and vim.fn.isdirectory("/opt/homebrew/opt/dotnet/libexec") == 1 then
        vim.env.DOTNET_ROOT = "/opt/homebrew/opt/dotnet/libexec"
      end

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

      -- Files in a Helm chart's templates folder are Helm, not plain YAML
      local function helm(path)
        return vim.fs.root(path, "Chart.yaml") and "helm" or nil
      end
      vim.filetype.add({
        pattern = {
          [".*/templates/.*%.ya?ml"] = { helm, { priority = 10 } },
          [".*/templates/.*%.tpl"] = { helm, { priority = 10 } },
        },
      })

      -- Teach the Lua server about Neovim's own functions
      vim.lsp.config("lua_ls", {
        settings = {
          Lua = {
            runtime = { version = "LuaJIT" },
            workspace = { library = { vim.env.VIMRUNTIME }, checkThirdParty = false },
          },
        },
      })

      for server, program in pairs(servers) do
        if vim.fn.executable(program) == 1 then
          vim.lsp.enable(server)
        end
      end

      -- Show errors at the end of the line
      vim.diagnostic.config({ virtual_text = true, severity_sort = true })

      vim.opt.completeopt = { "menuone", "noselect", "popup" }
      vim.api.nvim_create_autocmd("LspAttach", {
        callback = function(args)
          local client = assert(vim.lsp.get_client_by_id(args.data.client_id))
          if client:supports_method("textDocument/completion") then
            vim.lsp.completion.enable(true, client.id, args.buf, { autotrigger = true })
          end
          vim.keymap.set("n", "gd", vim.lsp.buf.definition, { buffer = args.buf, desc = "Go to definition" })
          vim.keymap.set("n", "<leader>cf", function()
            vim.lsp.buf.format()
          end, { buffer = args.buf, desc = "Format file" })
        end,
      })
    end,
  },
}
