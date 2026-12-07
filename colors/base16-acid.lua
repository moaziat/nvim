-- Palette from https://github.com/lot0x2c/candyflip
vim.o.background = "dark"
vim.cmd.highlight("clear")
vim.g.colors_name = "base16-acid"
require("base16-colorscheme").setup({
  base00 = "#1a1218", base01 = "#2a2028", base02 = "#3d2d38", base03 = "#927885",
  base04 = "#aa8e9b", base05 = "#d4b8c8", base06 = "#e8d0dc", base07 = "#f5e8ef",
  base08 = "#f03878", base09 = "#d47098", base0A = "#d050e0", base0B = "#10d4b0",
  base0C = "#00c8b0", base0D = "#00b8d4", base0E = "#f848b8", base0F = "#db487b",
})
