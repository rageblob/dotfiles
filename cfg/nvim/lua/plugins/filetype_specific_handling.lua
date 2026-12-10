local plugin = vim.pack.add
local map = vim.keymap.set

plugin({
  { src = "https://github.com/brianhuster/live-preview.nvim" },
  { src = "https://github.com/sQVe/sort.nvim" },
})
require('livepreview.config').set()
map('n', "<leader>op", "<cmd> LivePreview start <cr>", { desc = "open live preview in Browser" } )

require('sort').setup({})
