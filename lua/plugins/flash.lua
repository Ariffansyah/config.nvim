return {
  "folke/flash.nvim",
  opts = {
    modes = {
      search = {
        enabled = true,
        -- `F` = search forward, `<C-F>` = search backward
        triggers = {
          forward = { "F" },
          backward = { "<C-F>" },
        },
      },
      jump = {
        enabled = true,
        -- `t` = jump to char, `T` = jump to word
        triggers = { "t", "T" },
      },
    },
  },
}
