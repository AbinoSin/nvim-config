if true then return {} end -- WARN: REMOVE THIS LINE TO ACTIVATE THIS FILE

return {
  "AstroNvim/astrotheme",
  dir = vim.fn.stdpath "config" .. "/local-plugins/astrotheme",
  opts = {
    palette = "astrodark",
  },
}
