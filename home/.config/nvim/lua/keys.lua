local function paste_keep_register()
  return 'pgv"' .. vim.v.register .. 'y'
end

vim.keymap.set('n', '<Esc>', ':w<CR>', { desc = 'Save' })
vim.keymap.set('n', '<C-a>', 'ggVG', { desc = 'Select All' })
vim.keymap.set('x', 'p', paste_keep_register, { expr = true, desc = 'Paste' })
