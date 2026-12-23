-- Claude Code inside Neovim. Needs the `claude` command.
return {
  "coder/claudecode.nvim",
  version = "*", -- releases only
  cmd = {
    "ClaudeCode",
    "ClaudeCodeAdd",
    "ClaudeCodeCloseAllDiffs",
    "ClaudeCodeDiffAccept",
    "ClaudeCodeDiffDeny",
    "ClaudeCodeFocus",
    "ClaudeCodeSelectModel",
    "ClaudeCodeSend",
    "ClaudeCodeStatus",
  },
  keys = {
    { "<leader>cc", "<cmd>ClaudeCode<cr>", desc = "Claude: show or hide" },
    { "<leader>cr", "<cmd>ClaudeCode --resume<cr>", desc = "Claude: resume a conversation" },
    { "<leader>cs", "<cmd>ClaudeCodeAdd %<cr>", desc = "Claude: send this file" },
    { "<leader>cs", "<cmd>ClaudeCodeSend<cr>", mode = "x", desc = "Claude: send the selection" },
    { "<leader>cy", "<cmd>ClaudeCodeDiffAccept<cr>", desc = "Claude: accept the change" },
    { "<leader>cn", "<cmd>ClaudeCodeDiffDeny<cr>", desc = "Claude: reject the change" },
    { "<C-,>", "<cmd>ClaudeCodeFocus<cr>", mode = { "n", "t" }, desc = "Claude: switch to or from the panel" },
  },
  init = function()
    vim.api.nvim_create_autocmd("TermOpen", {
      callback = function(args)
        -- Terminal buffers are named term://folder//pid:command
        if not vim.api.nvim_buf_get_name(args.buf):match("//%d+:%S*claude") then
          return
        end
        -- Let Ctrl-w move between windows. Otherwise Claude receives it.
        vim.keymap.set("t", "<C-w>", [[<C-\><C-n><C-w>]], { buffer = args.buf, desc = "Window commands" })
        -- Start typing as soon as the panel is entered
        vim.api.nvim_create_autocmd("WinEnter", { buffer = args.buf, command = "startinsert" })
      end,
    })
  end,
  opts = {
    terminal = { provider = "native" }, -- Neovim's own terminal, so no extra plugin is needed
  },
}
