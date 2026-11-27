if true then return {} end -- WARN: REMOVE THIS LINE TO ACTIVATE THIS FILE

return {
  "Mirsmog/real-icons.nvim",
  build = ":RealIcons install",
  opts = {
    integrations = {
      neo_tree = true,
      nvim_tree = true,
      oil = true,
      mini_files = true,
      mini_statusline = true,
      telescope = true,
      telescope_file_browser = true,
      fzf_lua = true,
      snacks_picker = true,
      bufferline = true,
      lualine = true,
    },
  },
}
