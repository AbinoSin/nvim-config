if true then return {} end -- WARN: REMOVE THIS LINE TO ACTIVATE THIS FILE

return {
  "HiPhish/rainbow-delimiters.nvim",
  -- make sure it loads after AstroCommunity's version
  config = function()
    -- 1. Define ONLY 3 colors
    vim.api.nvim_set_hl(0, "RainbowColor1", { fg = "#ffc53d" })
    vim.api.nvim_set_hl(0, "RainbowColor2", { fg = "#d6409f" })
    vim.api.nvim_set_hl(0, "RainbowColor3", { fg = "#0090ff" })

    -- 2. Tell rainbow-delimiters to use only those 3, in order
    vim.g.rainbow_delimiters = {
      strategy = {
        [""] = "rainbow-delimiters.strategy.global",
        vim = "rainbow-delimiters.strategy.local",
        html = "rainbow-delimiters.strategy.noop",
      },
      query = {
        [""] = "rainbow-delimiters",
        lua = "rainbow-delimiters",
        javascript = "rainbow-delimiters",
        typescript = "rainbow-delimiters",
        css = "rainbow-delimiters",
      },
      priority = {
        [""] = 110,
        lua = 210,
      },
      highlight = {
        "RainbowColor1",
        "RainbowColor2",
        "RainbowColor3",
      },
    }
  end,
}
