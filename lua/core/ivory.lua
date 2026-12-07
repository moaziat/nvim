-- Colors from Kaung Htet's Ivory themes for Emacs.
-- https://github.com/khzaw/ivory-themes
local palettes = {
  light = {
    background = "#ffffff",
    panel = "#f7f7f7",
    selection = "#d8d8d8",
    comment = "#8a8a8a",
    muted = "#8a8a8a",
    foreground = "#111111",
    definition = "#111111",
    cursor = "#000000",
    error = "#8f1313",
    warning = "#6f5700",
    added = "#005000",
    info = "#333333",
    call = "#111111",
    syntax = "#111111",
    type = "#111111",
    string = "#606060",
    name = "#404040",
    search = "#d0d0d0",
    line = "#eeeeee",
    status = "#e2e2e2",
    status_inactive = "#f5f5f5",
    diff_add = "#c1f2d1",
    diff_change = "#f5edcf",
    diff_delete = "#ffd8d5",
  },
  dark = {
    background = "#000000",
    panel = "#0d0d0d",
    selection = "#3a3a3a",
    comment = "#5c5c5c",
    muted = "#777777",
    foreground = "#eeeeee",
    definition = "#d0d0d0",
    cursor = "#f2f2f2",
    error = "#ff5f5f",
    warning = "#e0c45a",
    added = "#8bd48b",
    info = "#d8d8d8",
    call = "#c2c2c2",
    syntax = "#9c9c9c",
    type = "#b8b8b8",
    string = "#c2c2c2",
    name = "#9c9c9c",
    search = "#4a4a4a",
    line = "#1a1a1a",
    status = "#303030",
    status_inactive = "#0e0e0e",
    diff_add = "#00381f",
    diff_change = "#373012",
    diff_delete = "#4f1119",
  },
}

return function(mode)
  local colors = palettes[mode]
  vim.o.background = mode
  vim.cmd.highlight("clear")
  vim.g.colors_name = "ivory-" .. mode

  require("base16-colorscheme").setup({
    base00 = colors.background,
    base01 = colors.panel,
    base02 = colors.selection,
    base03 = colors.comment,
    base04 = colors.muted,
    base05 = colors.foreground,
    base06 = colors.definition,
    base07 = colors.cursor,
    base08 = colors.error,
    base09 = colors.call,
    base0A = colors.type,
    base0B = colors.string,
    base0C = colors.name,
    base0D = colors.definition,
    base0E = colors.syntax,
    base0F = colors.name,
  })

  local highlights = {
    Cursor = { fg = colors.background, bg = colors.cursor },
    CursorLine = { bg = colors.line },
    Search = { fg = colors.foreground, bg = colors.search },
    IncSearch = { link = "Search" },
    CurSearch = { link = "Search" },
    StatusLine = { fg = colors.foreground, bg = colors.status },
    StatusLineNC = { fg = colors.muted, bg = colors.status_inactive },
    Function = { fg = colors.definition, bold = true },
    Keyword = { fg = colors.syntax, bold = true },
    Statement = { link = "Keyword" },
    Type = { fg = colors.type, bold = true },
    DiffAdd = { bg = colors.diff_add },
    DiffChange = { bg = colors.diff_change },
    DiffDelete = { fg = colors.error, bg = colors.diff_delete },
    DiffAdded = { fg = colors.added },
    DiffRemoved = { fg = colors.error },
    DiagnosticError = { fg = colors.error },
    DiagnosticWarn = { fg = colors.warning },
    DiagnosticInfo = { fg = colors.info },
    DiagnosticHint = { fg = colors.muted },
    ["@function.call"] = { fg = colors.call },
    ["@variable"] = { fg = colors.name },
  }

  for group, highlight in pairs(highlights) do
    vim.api.nvim_set_hl(0, group, highlight)
  end

  vim.g.terminal_color_1 = colors.error
  vim.g.terminal_color_2 = colors.added
  vim.g.terminal_color_3 = colors.warning
  vim.g.terminal_color_9 = colors.error
  vim.g.terminal_color_10 = colors.added
  vim.g.terminal_color_11 = colors.warning
end
