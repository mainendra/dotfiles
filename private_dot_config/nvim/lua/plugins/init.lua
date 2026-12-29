-- Plugin loader
-- Manages builtin plugins, LSP attach handler, and loads plugin modules

local map = vim.keymap.set
local pack_add = require('util').pack_add

-- Enable new UI (neovim 0.12+)
require('vim._core.ui2').enable({})

-- Builtin plugins
vim.cmd('packadd nvim.difftool')
vim.cmd('packadd nvim.undotree')
map('n', '<Leader>u', '<cmd>Undotree<CR>', { silent = true, desc = 'Toggle undotree' })
vim.cmd('packadd cfilter')
vim.cmd('packadd justify')

-- LSP plugins
pack_add('mason-org/mason.nvim')
pack_add('neovim/nvim-lspconfig')
pack_add('mason-org/mason-lspconfig.nvim')

vim.diagnostic.config({
  virtual_text = { severity = { min = vim.diagnostic.severity.INFO } },
  severity_sort = true,
  float = true,
})

vim.api.nvim_create_autocmd('LspAttach', {
  callback = function(ev)
    local function lmap(lhs, rhs, desc)
      map('n', lhs, rhs, { silent = true, buffer = ev.buf, desc = desc })
    end
    lmap('<Leader>lf', function() vim.lsp.buf.format({ async = true }) end, 'Format buffer')
    lmap('gd', vim.lsp.buf.definition, 'Go to definition')
    lmap('<Leader>ld', vim.diagnostic.open_float, 'Line diagnostics')
  end,
})

require('lsp')

-- UI plugins (loaded synchronously for colorscheme)
require('plugins.ui')

-- Deferred plugins (loaded after UI is ready)
vim.schedule(function()
  require('plugins.mini')
  require('plugins.tools')
end)

-- Pack management commands
vim.api.nvim_create_user_command('PackClean', function()
  local unused = vim.iter(vim.pack.get())
    :filter(function(plugin) return not plugin.active end)
    :map(function(plugin) return plugin.spec.name end)
    :totable()

  if vim.tbl_isempty(unused) then
    vim.notify('No unused plugins found.')
    return
  end

  vim.pack.del(unused)
end, { desc = 'Remove unused packs' })
