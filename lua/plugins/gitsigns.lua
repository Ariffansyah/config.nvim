return {
  "lewis6991/gitsigns.nvim",
  opts = {
    signs = {
      add = { text = "✚" },
      change = { text = "✎" },
      delete = { text = "✖" },
      topdelete = { text = "➖" },
      changedelete = { text = "➖" },
    },
    on_attach = function(bufnr)
      local gs = require("gitsigns")
      local map = function(mode, lhs, rhs, desc)
        vim.keymap.set(mode, lhs, rhs, { buffer = bufnr, desc = desc })
      end
      map("n", "<leader>ph", gs.preview_hunk, "Preview hunk")
      map("n", "<leader>bl", gs.blame_line, "Blame line")
      map("n", "<leader>hs", gs.stage_hunk, "Stage hunk")
      map("n", "<leader>hr", gs.reset_hunk, "Reset hunk")
      map("n", "<leader>hb", function()
        gs.blame_line({ full = true })
      end, "Blame line (full)")
      map("n", "<leader>hd", gs.diffthis, "Diff this")
      map("n", "<leader>hp", gs.preview_hunk_inline, "Preview hunk inline")
    end,
  },
}
