-- Define commands per filetype
local runners = {
  python = 'python3 %',
  javascript = 'bun run %',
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
  vim.cmd('botright 20split | term ' .. cmd)

  -- Tandai buffer ini sebagai code runner
  vim.b.is_code_runner = true
end

-- Keymap to trigger the runner
vim.keymap.set('n', '<leader>cr', run_code, { desc = 'Run current file' })

-- Saat terminal dibuka
vim.api.nvim_create_autocmd('TermOpen', {
  callback = function(args)
    vim.keymap.set('n', 'q', '<cmd>bdelete!<cr>', { buffer = args.buf, silent = true })
    -- Masuk ke terminal mode (hapus baris ini jika kamu tidak butuh input interaktif)
    vim.cmd('startinsert')
  end,
})

-- Saat proses di terminal selesai, otomatis pindah ke Normal mode
vim.api.nvim_create_autocmd('TermClose', {
  callback = function(args)
    if vim.b[args.buf].is_code_runner then
      vim.schedule(function()
        -- Pastikan buffer masih aktif/ada & sedang di terminal mode
        if vim.api.nvim_buf_is_valid(args.buf) and vim.api.nvim_get_mode().mode == 't' then
          vim.cmd('stopinsert')
        end
      end)
    end
  end,
})
