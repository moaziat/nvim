return {
  "catppuccin/nvim",
  name = "catppuccin",
  lazy = false,
  priority = 1100,
  config = function()
    require("catppuccin").setup({
      flavour = "macchiato",
      background = {
        light = "latte",
        dark = "macchiato",
      },
      transparent_background = false,
      term_colors = true,
      dim_inactive = {
        enabled = false,
      },
      styles = {
        comments = { "italic" },
        conditionals = { "italic" },
        functions = {},
        keywords = { "bold" },
        types = { "bold" },
      },
      auto_integrations = true,
      integrations = {
        blink_cmp = { style = "bordered" },
        gitsigns = true,
        markview = true,
        mason = true,
        nvimtree = true,
        snacks = { enabled = true },
        which_key = true,
      },
    })

    local themes = {
      dark = {
        background = "dark",
        colorscheme = "catppuccin-macchiato",
        label = "Catppuccin Macchiato",
      },
      light = {
        background = "light",
        colorscheme = "catppuccin-latte",
        label = "Catppuccin Latte",
      },
    }
    local mode = "dark"

    local function apply_theme(next_mode, notify)
      local theme = assert(themes[next_mode], "unknown theme mode: " .. tostring(next_mode))
      vim.opt.background = theme.background
      vim.cmd.colorscheme(theme.colorscheme)
      mode = next_mode
      if notify then
        vim.notify("Theme: " .. theme.label)
      end
    end

    local function toggle_theme()
      apply_theme(mode == "dark" and "light" or "dark", true)
    end

    apply_theme(mode, false)

    vim.api.nvim_create_user_command("ThemeDark", function()
      apply_theme("dark", true)
    end, { desc = "Use Catppuccin Macchiato" })
    vim.api.nvim_create_user_command("ThemeLight", function()
      apply_theme("light", true)
    end, { desc = "Use Catppuccin Latte" })
    vim.api.nvim_create_user_command("ThemeToggle", toggle_theme, {
      desc = "Toggle Catppuccin light / dark",
    })
    vim.keymap.set("n", "<leader>ut", toggle_theme, {
      silent = true,
      desc = "Toggle Catppuccin light / dark",
    })
  end,
}
