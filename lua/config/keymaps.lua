-- Keymaps are automatically loaded on the VeryLazy event
-- Default keymaps that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/keymaps.lua
-- Add any additional keymaps here
vim.keymap.set("i", "<C-H>", "<C-W>", { desc = "Delete previous word in insert mode" })
vim.keymap.set("i", "<C-BS>", "<C-w>", { desc = "Delete previous word in insert mode" })

-- Accept Copilot suggestion (Tab also works, via blink)
vim.keymap.set("i", "<C-j>", function()
  vim.lsp.inline_completion.get()
end, { desc = "Accept Copilot suggestion" })

Snacks.toggle({
  name = "Copilot ghost text",
  get = function()
    return vim.g.copilot_ghost ~= false
  end,
  set = function(on)
    vim.g.copilot_ghost = on
    for _, client in ipairs(vim.lsp.get_clients({ name = "copilot" })) do
      -- Buffer by buffer: without a bufnr, Neovim 0.12 rebuilds each buffer's
      -- ghost text with this client alone and drops the others' (Vi's).
      local bufs = vim.tbl_keys(client.attached_buffers)
      if #bufs == 0 then
        vim.lsp.inline_completion.enable(on, { client_id = client.id })
      end
      for _, buf in ipairs(bufs) do
        vim.lsp.inline_completion.enable(on, { client_id = client.id, bufnr = buf })
      end
    end
  end,
}):map("<leader>uP")

-- Show notification history
vim.keymap.set("n", "<leader>nh", "<cmd>Noice history<cr>", { desc = "Show notification history" })

vim.keymap.set("n", "<leader>fp", function()
  Snacks.picker.projects()
end, { desc = "Projects" })

vim.keymap.set("n", "ga", vim.lsp.buf.code_action, { desc = "LSP code action" })

-- GUI-style copy/paste with the system clipboard
vim.keymap.set("x", "<C-c>", '"+y', { desc = "Copy to system clipboard" })
vim.keymap.set("n", "<C-c>", '"+yy', { desc = "Copy line to system clipboard" })
vim.keymap.set("i", "<C-v>", "<C-r>+", { desc = "Paste from system clipboard" })

-- Navigation + formatting cheatsheet (daily drivers). Full list: <leader>K
vim.keymap.set("n", "<leader>k", function()
  Snacks.win({
    title = " Navigate & Format ",
    border = "rounded",
    width = 64,
    height = 42,
    bo = { filetype = "markdown", modifiable = false },
    wo = { conceallevel = 2 },
    keys = { q = "close", ["<esc>"] = "close" },
    text = {
      "## Move around",
      "  h j k l        left down up right",
      "  5j / 3k        jump 5 down / 3 up (any number)",
      "  Ctrl-d / u     half page down / up",
      "  Ctrl-f / b     full page down / up",
      "  H M L          top / middle / bottom of screen",
      "  gg / G         top / bottom of file",
      "  { }            jump by paragraph",
      "  [ [ ] ]        jump by function",
      "  F + char       flash: jump to a char anywhere",
      "  t / T          flash: jump to a char / word",
      "  Ctrl-h/j/k/l   move between splits",
      "  A-h / A-l      move between buffers",
      "",
      "## Select text",
      "  v              start visual (then any motion)",
      "  V              visual by line",
      "  Ctrl-v         visual block",
      "  vip / viw / a\"  paragraph / word / quotes",
      "  5v j           select 5 lines down",
      "",
      "## Comment & format",
      "  gcc            comment this line",
      "  gc (visual)    comment selection",
      "  gbc            toggle block comment",
      "  <leader>cf     format file",
      "",
      "## Edit lines",
      "  A-j / A-k      move line / selection down / up",
      "  5<A-j>         move line down 5",
      "  dd / 3dd       delete line / 3 lines",
      "  p / P          paste after / before",
      "  yy / y5w       yank line / 5 words",
      "  gS             split / join line",
      "",
      "## Find & jump (code)",
      "  gd / gr        go to definition / references",
      "  K              hover docs",
      "  <leader>cr     rename symbol",
      "  ga             code action",
      "  <leader>space  find files   <leader>/  grep",
    },
  })
end, { desc = "Navigate & format cheatsheet" })

-- Full keymap list (every mapped key + its description)
vim.keymap.set("n", "<leader>K", "<cmd>help keymaps<cr>", { desc = "All keymaps" })
