-- Autocommands

-- Trim trailing whitespace on save (uses mini.trailspace); skip markdown, where trailing spaces mean a line break
vim.api.nvim_create_autocmd('BufWritePre', {
  callback = function()
    local ok, trailspace = pcall(require, 'mini.trailspace')
    if ok and vim.bo.filetype ~= 'markdown' then trailspace.trim() end
  end,
})
