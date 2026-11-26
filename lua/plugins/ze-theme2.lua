if true then return {} end -- WARN: REMOVE THIS LINE TO ACTIVATE THIS FILE

return {
  {
    "olimorris/onedarkpro.nvim",
    priority = 1000,
    -- opts = {
    --   style = "night", -- Options: "night", "storm", "moon", or "day"
    -- },
  },
  {
    "AstroNvim/astroui",
    ---@type AstroUIOpts
    opts = {
      colorscheme = "onedark",
    },
  },
}
