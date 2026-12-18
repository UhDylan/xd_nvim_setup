require "nvchad.mappings"

-- add yours here

local map = vim.keymap.set

local function switch_tabufline(direction)
  if vim.wo.winfixbuf then
    for _, win in ipairs(vim.api.nvim_tabpage_list_wins(0)) do
      if not vim.wo[win].winfixbuf then
        vim.api.nvim_set_current_win(win)
        break
      end
    end
  end
  if not vim.wo.winfixbuf then
    require("nvchad.tabufline")[direction]()
  end
end

map("n", "<Tab>", function()
  switch_tabufline("next")
end, { desc = "buffer goto next" })

map("n", "<S-Tab>", function()
  switch_tabufline("prev")
end, { desc = "buffer goto prev" })

map("n", ";", ":", { desc = "CMD enter command mode" })
map("i", "jk", "<ESC>")
map("n", "-", "<CMD>Oil<CR>", { desc = "open parent directory"})
map({ "n", "i", "v" }, "<C-s>", "<cmd> w <cr>")
