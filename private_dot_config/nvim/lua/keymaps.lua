-- General keymaps (non-plugin)

local map = vim.keymap.set

-- Indentation (keep selection)
map('v', '>', '>gv')
map('v', '<', '<gv')

-- Clear highlights
map('n', '\\', '<cmd>noh<CR>')

-- Join lines
map('n', '<Leader>j', ':j<CR>')
map('n', '<Leader>J', ':j!<CR>')

-- Save/quit
map('n', '<Leader>w', ':w<CR>', { desc = 'Save' })
map('n', '<Leader>W', ':wq<CR>', { desc = 'Save and quit' })
map('n', '<Leader>q', ':q<CR>', { desc = 'Quit' })
map('n', '<Leader>Q', ':q!<CR>', { desc = 'Force quit' })

-- Copy file path to clipboard
map('n', '<Leader>cp', ':let @+=expand("%")<CR>', { desc = 'Copy relative path' })
map('n', '<Leader>cn', ':let @+=expand("%:t")<CR>', { desc = 'Copy filename' })
map('n', '<Leader>cf', ':let @+=expand("%:p")<CR>', { desc = 'Copy full path' })

-- Only window
map('n', '<Leader>on', ':only<CR>', { desc = 'Close other windows' })

-- Diff
map('n', '<Leader>dt', ':diffthis<CR>', { desc = 'Diff this' })
map('n', '<Leader>do', ':diffoff<CR>', { desc = 'Diff off' })
map('n', '<Leader>dv', ':vs | :enew | :only | :vs | :enew<CR>', { desc = 'Diff view setup' })

-- Paste over selection without yanking
map('x', 'p', [["_dP]])

-- Quickfix
map('n', '<Leader>co', ':copen<CR>', { desc = 'Open quickfix' })
