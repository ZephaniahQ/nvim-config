require("zephaniah")

vim.api.nvim_set_keymap('i','jk', '<Esc>', { noremap = true, silent = true} )
vim.api.nvim_set_keymap('i','kj', '<Esc>', { noremap = true, silent = true} )
vim.api.nvim_set_keymap('i','<CapsLock>', '<Esc>', { noremap = true, silent = true} )
vim.keymap.set("n", "<leader>y", '"+y')
vim.keymap.set("n", "<leader>p", '"+p')
