-- if true then return {} end -- WARN: REMOVE THIS LINE TO ACTIVATE THIS FILE

return {
  {
    "saghen/blink.cmp",
    opts = {
      cmdline = {
        enabled = true,
        completion = {
          menu = {
            auto_show = true, -- automatically show dropdown as you type `:`
          },
        },
      },
    },
  },
}
