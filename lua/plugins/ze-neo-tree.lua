-- if true then return {} end -- WARN: REMOVE THIS LINE TO ACTIVATE THIS FILE

return {
  {
    "nvim-neo-tree/neo-tree.nvim",
    opts = {
      window = {
        position = "right",
        width = 50,
      },
      filesystem = {
        filtered_items = {
          visible = true, -- Show hidden files by default (faded out)
          hide_dotfiles = false, -- Don't hide files starting with a dot
          hide_gitignored = false, -- Optional: set to false if you also want to see gitignored files by default
        },
      },
    },
  },
}
