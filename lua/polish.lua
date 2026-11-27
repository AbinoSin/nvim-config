-- if true then return end -- WARN: REMOVE THIS LINE TO ACTIVATE THIS FILE

-- This will run last in the setup process.
-- This is just pure lua so anything that doesn't
-- fit in the normal config locations above can go here

---------------------------
-- ONLY NEOVIDE SPECIFIC --
---------------------------
if vim.g.neovide then
  --> FONTS
  vim.o.guifont = "JetBrainsMono Nerd Font:h13"

  --> UI PANELS
  vim.g.neovide_floating_blur_amount_x = 4.0
  vim.g.neovide_floating_blur_amount_y = 4.0
  vim.g.neovide_floating_shadow = false

  --> CURSOR COLOR ON MODE CHANGES
  local function set_cursor_colors()
    -- Normal: Blue block
    vim.api.nvim_set_hl(0, "CursorNormal", { bg = "#50A4E9", fg = "#000000" })
    -- Insert: Green line
    vim.api.nvim_set_hl(0, "CursorInsert", { bg = "#75AD47", fg = "#000000" })
    -- Visual: Pink block (see note below on hollow look)
    vim.api.nvim_set_hl(0, "CursorVisual", { bg = "#CC83E3", fg = "#000000" })
    -- Replace: Red underline
    vim.api.nvim_set_hl(0, "CursorReplace", { bg = "#F8747E", fg = "#000000" })
  end
  set_cursor_colors()
  vim.api.nvim_create_autocmd("ColorScheme", {
    callback = set_cursor_colors,
  })
  vim.opt.guicursor = {
    "n-c-sm:block-CursorNormal",
    "i-ci-ve:ver25-CursorInsert",
    "v:block-CursorVisual",
    "r-cr-o:hor20-CursorReplace",
  }
end
