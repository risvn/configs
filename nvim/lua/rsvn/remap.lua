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


vim.keymap.set("n", "X", function()
  vim.cmd("write")

  local file = vim.fn.expand("%:p")
  local term_cmd = "python3 " .. vim.fn.shellescape(file)

  -- Look for an existing terminal buffer
  local term_buf = nil
  for _, buf in ipairs(vim.api.nvim_list_bufs()) do
    if vim.bo[buf].buftype == "terminal" then
      term_buf = buf
      break
    end
  end

  if term_buf then
    -- Reuse existing terminal
    local win = vim.fn.bufwinid(term_buf)
    if win ~= -1 then
      vim.api.nvim_set_current_win(win)
    else
      vim.cmd("botright split")
      vim.api.nvim_set_current_buf(term_buf)
    end
    -- Send the command to the terminal
    vim.api.nvim_chan_send(vim.b[term_buf].terminal_job_id, term_cmd .. "\n")
  else
    -- No terminal exists → create one
    vim.cmd("botright split")
    vim.cmd("terminal " .. term_cmd)
  end

  vim.cmd("startinsert")
end, { desc = "Run Python file (reuse terminal)" })


-- ===== File Header =====
local function insert_file_header()
  local filename = vim.fn.expand("%:t")
  local date = os.date("%Y-%m-%d")
  local header = {
    "#==============================================================================#",
    "#File: " .. filename .. " $",
    "#Date: " .. date .. " $",
    "#Revision: $",
    "#Creator: rizwan $",
    "#Notice: (C) Copyright 2027 by rizwan, Inc. All Rights Reserved. $",
    "#==============================================================================#",
  }
  vim.api.nvim_buf_set_lines(0, 0, 0, false, header)
end

vim.keymap.set("n", "<leader>h", insert_file_header, { desc = "Insert file header" })
