return {
  "RRethy/nvim-base16",
  lazy = false,
  priority = 1100,
  config = function()
    local themes = {
      dark = { name = "Base16 Acid", colorscheme = "base16-acid" },
      light = { name = "Ivory Light", colorscheme = "ivory-light" },
    }

    local function apply_theme(next_mode, notify)
      local theme = themes[next_mode]
      vim.cmd.colorscheme(theme.colorscheme)

      if notify then
        vim.notify("Theme: " .. theme.name)
      end
    end

    apply_theme("dark", false)

    local function toggle_theme()
      local next_mode = vim.o.background == "dark" and "light" or "dark"
      apply_theme(next_mode, true)
    end

    vim.api.nvim_create_user_command("ThemeDark", function()
      apply_theme("dark", true)
    end, { desc = "Use Base16 Acid" })
    vim.api.nvim_create_user_command("ThemeLight", function()
      apply_theme("light", true)
    end, { desc = "Use Ivory Light" })
    vim.api.nvim_create_user_command("ThemeToggle", toggle_theme, {
      desc = "Toggle Ivory Light / Base16 Acid",
    })
    vim.keymap.set("n", "<leader>ut", toggle_theme, {
      silent = true,
      desc = "Toggle Ivory Light / Base16 Acid",
    })
  end,
}
