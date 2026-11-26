-- if true then return {} end -- WARN: REMOVE THIS LINE TO ACTIVATE THIS FILE

-- run this to see config after AstroNvim has merged everything:
-- :lua print(vim.inspect(require("gitsigns.config").config))

return {
  {
    "lewis6991/gitsigns.nvim",
    opts = {
      sign_priority = 100,
    },
  },
}
