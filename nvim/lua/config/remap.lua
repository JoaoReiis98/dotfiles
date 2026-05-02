vim.g.mapleader = " "
vim.keymap.set('n', '<leader>d', vim.diagnostic.open_float, { desc = "Show diagnostics" })
vim.keymap.set('n', '<leader><leader>', '<C-^>', { silent = true })
vim.keymap.set('n', '<leader>ca', vim.lsp.buf.code_action, { desc = "Code action" })

vim.keymap.set('x', "<leader>p", "\"_dP", { desc = "Paste without overwriting register" })
vim.keymap.set('n', "<leader>y", "\"+y", { desc = "Yank to system clipboard" })
vim.keymap.set('v', "<leader>y", "\"+y", { desc = "Yank to system clipboard" })

vim.keymap.set('n', '<C-s>', ':w<CR>', { noremap = true })

vim.keymap.set('n', '<F1>', '<Nop>', { noremap = true })
vim.keymap.set('i', '<F1>', '<Nop>', { noremap = true })
vim.keymap.set('v', '<F1>', '<Nop>', { noremap = true })
