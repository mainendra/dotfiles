-- Autocommands

-- Trim trailing whitespace on save (uses mini.trailspace); skip markdown, where trailing spaces mean a line break
vim.api.nvim_create_autocmd('BufWritePre', {
  callback = function()
    if vim.bo.filetype ~= 'markdown' and _G.MiniTrailspace then MiniTrailspace.trim() end
  end,
})
