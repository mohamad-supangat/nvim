local plugins = {
  { src = 'https://github.com/nvim-lua/plenary.nvim' },

  { src = 'https://github.com/nvim-mini/mini.nvim' },
  { src = 'https://github.com/folke/snacks.nvim' },

  -- snippets
  { src = 'https://github.com/rafamadriz/friendly-snippets' },
  { src = 'https://github.com/chrisgrieser/nvim-scissors' },

  { src = 'https://github.com/MagicDuck/grug-far.nvim' },
  { src = 'https://github.com/smart-splits-nvim/backend-tmux' },
  { src = 'https://github.com/smart-splits-nvim/smart-splits.nvim' },
  { src = 'https://github.com/backdround/improved-search.nvim' },
  { src = 'https://github.com/ingur/floatty.nvim' },

  -- completion
  { src = 'https://github.com/saghen/blink.lib' },
  { src = 'https://github.com/saghen/blink.cmp' },

  -- ai helpers
  { src = 'https://github.com/milanglacier/minuet-ai.nvim' },

  { src = 'https://github.com/vim-polyglot/vim-polyglot' },

  { src = 'https://github.com/neovim/nvim-lspconfig' },
  { src = 'https://github.com/mason-org/mason.nvim' },
  { src = 'https://github.com/mason-org/mason-lspconfig.nvim' },
  { src = 'https://github.com/stevearc/conform.nvim' },

  -- ai chats
  { src = 'https://github.com/olimorris/codecompanion.nvim' },
  { src = 'https://github.com/ravitemer/codecompanion-history.nvim' },
  -- { src = 'https://github.com/azorng/goose.nvim' },
  --
  { src = 'https://github.com/noisesfromspace/touchup.nvim' },
  { src = 'https://github.com/NeogitOrg/neogit' }, -- magit / git ui alternative to lazygit,
  { src = 'https://github.com/hedyhli/outline.nvim' },
  { src = 'https://github.com/Bekaboo/dropbar.nvim' },
  { src = 'https://github.com/LongYinStudio/suda.nvim' },

  { src = 'https://github.com/romus204/tree-sitter-manager.nvim' },
  { src = 'https://github.com/JoosepAlviste/nvim-ts-context-commentstring' },
  { src = 'https://github.com/windwp/nvim-ts-autotag' },
  { src = 'https://github.com/danymat/neogen' },
}

vim.pack.add(plugins)

_G.Config = {}

local gr = vim.api.nvim_create_augroup('custom-config', {})
Config.new_autocmd = function(event, pattern, callback, desc)
  local opts = { group = gr, pattern = pattern, callback = callback, desc = desc }
  vim.api.nvim_create_autocmd(event, opts)
end
