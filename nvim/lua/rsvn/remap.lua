vim.g.mapleader= " "
vim.keymap.set("n","<leader>x",vim.cmd.Ex)

-- Press jk fast to exit insert mode 
vim.keymap.set("i", "jk", "<ESC>")
vim.keymap.set("i", "kj", "<ESC>")
vim.keymap.set('n', '<C-b>', '<C-v>', { noremap = true })

-- moving the selected region to left,right,top,bottom
vim.keymap.set("x", "J", ":m '>+1<CR>gv=gv", { silent = true })
vim.keymap.set("x", "K", ":m '<-2<CR>gv=gv", { silent = true })
vim.keymap.set("x", "H", "<gv", { silent = true })
vim.keymap.set("x", "L", ">gv", { silent = true })

-- runnign python file 
vim.keymap.set("n", "X", function()
    vim.cmd("write")
    local file = vim.fn.expand("%:p")
    vim.cmd("botright split")
    vim.cmd("terminal python3 " .. vim.fn.shellescape(file))
    vim.cmd("startinsert")
end, { desc = "Run Python file" })
