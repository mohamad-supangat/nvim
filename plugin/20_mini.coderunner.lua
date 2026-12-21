-- Define commands per filetype
local runners = {
  python = 'python3 %',
  javascript = 'bun run  %',
  typescript = 'bun run %',
  lua = 'lua %',
  go = 'go run %',
  rust = 'cargo run',
  sh = 'bash %',
}

local function run_code()
  -- Save current file before running
  vim.cmd('silent! write')

  local ft = vim.bo.filetype
  local cmd = runners[ft]

  if not cmd then
    vim.notify('No runner configured for filetype: ' .. ft, vim.log.levels.WARN)
    return
  end

  -- Expand '%' to the current file path (escaped for shell safety)
  local file = vim.fn.shellescape(vim.fn.expand('%'))
  cmd = cmd:gsub('%%', file)

  -- Open a bottom split terminal and execute
  vim.cmd('botright 12split | term ' .. cmd)
end

-- Keymap to trigger the runner
vim.keymap.set('n', '<leader>cr', run_code, { desc = 'Run current file' })

vim.api.nvim_create_autocmd('TermOpen', {
  callback = function(args)
    vim.keymap.set('n', 'q', '<cmd>bdelete!<cr>', { buffer = args.buf, silent = true })
  end,
})
