-- if true then return {} end -- WARN: REMOVE THIS LINE TO ACTIVATE THIS FILE

return {
  {
    "folke/snacks.nvim",
    opts = {
      notifier = {
        top_down = false,
      },
      scroll = {
        enabled = not vim.g.neovide, -- set true for terminal false for neovide
        -- animate = {
        --   duration = { step = 15, total = 200 },
        --   easing = "linear",
        -- },
        -- Smooth scrolling even for fast repeated movements
        spam_detection = {
          enabled = false,
        },
      },
    },
  },
}
