require('tree-sitter-manager').setup()
require('nvim-ts-autotag').setup()
require('neogen').setup {}
-- require('ts_context_commentstring').setup {
--   enable_autocmd = false,
-- }

vim.api.nvim_set_keymap('n', '<Leader>nf', ":lua require('neogen').generate()<CR>")
