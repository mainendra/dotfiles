-- LSP server configuration via Mason
-- Must be loaded after mason, mason-lspconfig and nvim-lspconfig are added.

require('mason').setup()
require('mason-lspconfig').setup({
  automatic_enable = true,
  ensure_installed = {
    'lua_ls',
    'cssls',
    'cssmodules_ls',
    'oxlint',
    'eslint',
    'html',
    'jsonls',
    'marksman',
    'svelte',
    'tailwindcss',
    'vtsls',
    'typos_lsp',
    'vimls',
    'yamlls',
  },
})

vim.lsp.config('lua_ls', {
  settings = {
    Lua = {
      runtime = {
        version = 'LuaJIT',
      },
      diagnostics = {
        globals = { 'vim' },
      },
      workspace = {
        library = {
          vim.env.VIMRUNTIME,
          vim.fn.stdpath('config') .. '/lua',
          '${3rd}/luv/library',
          '${3rd}/busted/library',
        },
        checkThirdParty = false,
      },
    },
  },
})

vim.lsp.config('vtsls', {
  workspace_required = true,
})
vim.lsp.config('tailwindcss', {
  filetypes = { 'html', 'css', 'scss', 'less', 'javascript', 'javascriptreact', 'typescript', 'typescriptreact', 'svelte', 'vue', 'astro' },
})
-- Neovim has no detection for lspconfig's default compound filetypes
-- (markdown.mdx, yaml.docker-compose, ...), which makes :checkhealth warn.
vim.lsp.config('marksman', {
  filetypes = { 'markdown' },
})
vim.lsp.config('yamlls', {
  filetypes = { 'yaml' },
})
