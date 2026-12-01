---@type LazySpec
return {
  { "catppuccin/nvim", name = "catppuccin", lazy = false, priority = 1000 },
  { "scottmckendry/cyberdream.nvim", lazy = false, priority = 1000 },
  { "shaunsingh/nord.nvim", lazy = false, priority = 1000 },
  { "rebelot/kanagawa.nvim", lazy = false, priority = 1000 },
  { "folke/tokyonight.nvim", lazy = false, priority = 1000 },
  { "Mofiqul/dracula.nvim", lazy = false, priority = 1000 },
  { "maxmx03/fluoromachine.nvim", lazy = false, priority = 1000 },
  { "kbraggins/duskhaven.nvim", lazy = false, priority = 1000 },
  {
    "vertexE/synth.nvim",
    main = "synth",
    lazy = false,
    priority = 1000,
    opts = {
      override_colors = {
        text_200 = "#DDDFE3",
        green = "#36E294",
      },
      override_hl = function()
        return { Comment = { fg = "#536477", italic = true } }
      end,
    },
  },
  { "hyperb1iss/silkcircuit", lazy = false, priority = 1000 },
  {
    "lalitmee/cobalt2.nvim",
    lazy = false,
    priority = 1000,
    dependencies = { { "tjdevries/colorbuddy.nvim", tag = "v1.0.0" } },
  },
}
