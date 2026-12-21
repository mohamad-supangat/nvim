vim.filetype.add({
  extension = {
    njk = 'njk',
  },
  pattern = {
    ['.*%.blade%.php'] = 'blade',
  },
})
vim.api.nvim_create_autocmd({ "BufRead", "BufNewFile" }, {
  pattern = "*.njk",
  callback = function()
    vim.bo.filetype = "html"
  end,
})

-- Daftarkan parser html (atau jinja) untuk filetype njk
vim.treesitter.language.register('html', 'njk')

require('tree-sitter-manager').setup()
require('nvim-ts-autotag').setup()
require('neogen').setup {}
-- require('ts_context_commentstring').setup {
--   enable_autocmd = false,
-- }

vim.api.nvim_set_keymap('n', '<Leader>nf', ":lua require('neogen').generate()<CR>")
