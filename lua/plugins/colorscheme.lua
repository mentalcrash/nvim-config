-- lua/plugins/colorscheme.lua

return {
  -- 2026년 가장 인기있는 테마들 중 택 1

  -- Option A: Catppuccin (가장 인기, 부드러운 색감)
  {
    "catppuccin/nvim",
    name = "catppuccin",
    priority = 1000,
    opts = {
      flavour = "mocha", -- 다크: mocha, frappe / 라이트: latte
      transparent_background = false,
      integrations = {
        cmp = true,
        gitsigns = true,
        treesitter = true,
        notify = false,
        mini = { enabled = true },
        native_lsp = {
          enabled = true,
          underlines = {
            errors = { "undercurl" },
            hints = { "undercurl" },
            warnings = { "undercurl" },
            information = { "undercurl" },
          },
        },
      },
    },
  },

  -- LazyVim에 테마 적용
  {
    "LazyVim/LazyVim",
    opts = {
      colorscheme = "catppuccin",
      -- 다른 인기 테마: "tokyonight", "rose-pine", "kanagawa", "gruvbox"
    },
  },
}
