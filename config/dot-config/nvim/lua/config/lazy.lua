-- Bootstrap lazy.nvim
local lazypath = vim.fn.stdpath("data") .. "/lazy/lazy.nvim"
if not (vim.uv or vim.loop).fs_stat(lazypath) then
  local lazyrepo = "https://github.com/folke/lazy.nvim.git"
  local out = vim.fn.system({ "git", "clone", "--filter=blob:none", "--branch=stable", lazyrepo, lazypath })
  if vim.v.shell_error ~= 0 then
    vim.api.nvim_echo({
      { "Failed to clone lazy.nvim:\n", "ErrorMsg" },
      { out, "WarningMsg" },
      { "\nPress any key to exit..." },
    }, true, {})
    vim.fn.getchar()
    os.exit(1)
  end
end
vim.opt.rtp:prepend(lazypath)

-- Make sure to setup `mapleader` and `maplocalleader` before
-- loading lazy.nvim so that mappings are correct.
-- This is also a good place to setup other settings (vim.opt)
vim.g.mapleader = " "
vim.g.maplocalleader = "\\"

-- Setup lazy.nvim
require("lazy").setup({
  spec = {
    -- import your plugins
    { import = "plugins" },
  },
  -- Configure any other settings here. See the documentation for more details.
  -- colorscheme that will be used when installing plugins.
  install = { colorscheme = { "habamax" } },
  -- no update popups; the daily auto-update below replaces the checker
  checker = { enabled = false },
})

-- Quietly update plugins in the background, at most once a day.
-- Updates take effect the next time Neovim starts. Only failures notify.
-- To undo a bad update, restore lazy-lock.json with git and run :Lazy restore
vim.api.nvim_create_autocmd("User", {
  pattern = "VeryLazy",
  once = true,
  callback = function()
    if #vim.api.nvim_list_uis() == 0 then
      return -- skip headless runs
    end
    local stamp = vim.fn.stdpath("state") .. "/lazy-auto-update"
    local stat = vim.uv.fs_stat(stamp)
    if stat and os.time() - stat.mtime.sec < 24 * 60 * 60 then
      return
    end
    vim.fn.writefile({}, stamp)
    require("lazy").update({ show = false }):wait(vim.schedule_wrap(function()
      if require("lazy.manage.checker").has_errors() then
        vim.notify("Plugin auto-update failed. Run :Lazy for details.", vim.log.levels.WARN)
      end
    end))
  end,
})
