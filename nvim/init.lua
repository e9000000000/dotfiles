-- Don't keep file copies, swap files or undo logs on disk.
vim.opt.backup = false
vim.opt.writebackup = false
vim.opt.swapfile = false
vim.opt.undofile = false
vim.opt.shelltemp = false

-- Keep the main window transparent over Ghostty.
vim.opt.termguicolors = true
vim.opt.background = "dark"
vim.cmd.packadd("tokyonight.nvim")
require("tokyonight").setup({
  style = "night",
  transparent = true,
  styles = { sidebars = "transparent" },
  -- Keep comments readable on bright wallpaper.
  on_colors = function(colors)
    colors.bg = "#10121b"
    colors.fg = "#e1e3e7"
    colors.blue = "#a4c9fe"
    colors.bg_visual = "#23466d"
    colors.comment = "#c2c7cf"
  end,
  cache = false,
})
vim.cmd.colorscheme("tokyonight-night")
