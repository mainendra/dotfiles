-- Editor options
-- Only options that differ from Neovim defaults are set here

local opt = vim.opt
local indent = 4

-- Indentation
opt.shiftwidth = indent      -- Number of spaces for each step of (auto)indent
opt.tabstop = indent         -- Number of spaces a <Tab> counts for
opt.softtabstop = indent     -- Number of spaces a <Tab> counts for while editing
opt.expandtab = true         -- Convert tabs to spaces
opt.shiftround = true        -- Round indent to multiple of shiftwidth

-- Search
opt.inccommand = 'split'     -- Show live preview of :substitute in a split

-- UI
opt.signcolumn = 'yes:1'     -- Always show sign column with width of 1
opt.winblend = 0             -- Opaque floating windows (opt out of mini.basics extra_ui transparency)
opt.pumblend = 0             -- Opaque popup menu (opt out of mini.basics extra_ui transparency)
opt.background = 'dark'      -- Use dark variant of colorscheme

-- Scrolling
opt.scrolloff = 4            -- Min lines to keep above/below cursor
opt.sidescrolloff = 8        -- Min columns to keep left/right of cursor

-- Files and buffers
opt.swapfile = false         -- Disable swap file creation
opt.confirm = true           -- Prompt to save changes instead of failing

-- Completion
opt.completeopt = 'menuone,noinsert,noselect' -- Show menu even for one match, don't auto-insert or select

-- Folding (treesitter-based)
opt.foldmethod = 'expr'
opt.foldexpr = 'v:lua.vim.treesitter.foldexpr()'
opt.foldlevelstart = 99      -- Start with all folds open

-- Misc
opt.updatetime = 200         -- CursorHold delay (ms)
opt.clipboard = 'unnamedplus' -- Use system clipboard for all yank/paste
