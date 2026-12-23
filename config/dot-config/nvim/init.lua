require("config.lazy")

local opt = vim.opt

-- Line numbers and columns
opt.number = true
opt.relativenumber = true
opt.cursorcolumn = true
opt.signcolumn = "yes" -- stop text shifting when errors appear
opt.scrolloff = 8      -- keep lines visible around the cursor

-- Indent with 2 spaces. Languages with their own standard, such as Go and
-- Python, override this.
opt.expandtab = true
opt.shiftwidth = 2
opt.tabstop = 2
opt.softtabstop = 2
vim.g.markdown_recommended_style = 0

-- Searches ignore case unless they contain a capital
opt.ignorecase = true
opt.smartcase = true

-- Undo still works after closing a file
opt.undofile = true

-- Open splits to the right and below
opt.splitright = true
opt.splitbelow = true
