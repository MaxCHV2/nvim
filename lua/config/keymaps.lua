vim.keymap.set('n', '<leader>bd', ':bd!<cr>', {desc = "Close current buffer" })

vim.keymap.set('', '<leader>rr', ':source %<cr>', { desc = "Source the current file" })

vim.keymap.set('v', '>', '>gv', { desc = "after tab in re-select the same"})
vim.keymap.set('v', '<', '<gv', { desc = "after tab out re-select the same"})

vim.keymap.set('n', 'n', 'nzzzv', { desc = "Goes to the next result on the seach and put the cursor in the middle"})
vim.keymap.set('n', 'N', 'Nzzzv', { desc = "Goes to the prev result on the seach and put the cursor in the middle"})

-- Limpiar resaltado de búsqueda con <Esc> en modo normal
vim.keymap.set('n', '<Esc>', '<cmd>nohlsearch<CR>', { desc = "Clear search highlight" })

-- Mover bloques seleccionados arriba/abajo en modo visual
vim.keymap.set('v', 'J', ":m '>+1<CR>gv=gv", { desc = "Move selection down" })
vim.keymap.set('v', 'K', ":m '<-2<CR>gv=gv", { desc = "Move selection up" })

-- Mantener el cursor centrado al avanzar/retroceder media página
vim.keymap.set('n', '<C-d>', '<C-d>zz', { desc = "Half page down centered" })
vim.keymap.set('n', '<C-u>', '<C-u>zz', { desc = "Half page up centered" })
