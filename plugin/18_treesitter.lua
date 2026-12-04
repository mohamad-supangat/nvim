require('tree-sitter-manager').setup()
require('nvim-ts-autotag').setup()

require('ts_context_commentstring').setup {
  enable_autocmd = false,
}
