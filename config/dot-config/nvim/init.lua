require("config.lazy")

vim.wo.number = true
vim.wo.relativenumber = true

vim.opt.expandtab=true
vim.opt.shiftwidth=2
vim.opt.tabstop=2
vim.opt.softtabstop=2

vim.g.markdown_recommended_style = 0
vim.g.yamls_recommended_style = 0


vim.opt_local.cursorcolumn = true  -- Highlight the current column
vim.opt_local.shiftwidth = 2        -- Number of spaces for each indentation
vim.opt_local.softtabstop = 2       -- Spaces that a <Tab> counts for
vim.opt_local.tabstop = 2            -- Spaces that a <Tab> in the file counts for
vim.opt_local.expandtab = true       -- Convert tabs to spaces
