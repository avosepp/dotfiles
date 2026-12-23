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
  opts = {
    terminal = { provider = "native" }, -- Neovim's own terminal, so no extra plugin is needed
  },
}
