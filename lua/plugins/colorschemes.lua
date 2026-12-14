---@type LazySpec
return {
  {
    "flazz/vim-colorschemes",
    commit = "fd8f122cef604330c96a6a6e434682dbdfb878c9",
    lazy = false,
    priority = 950,
    config = function(plugin)
      -- Standalone themes take precedence over copies in the collection.
      vim.opt.runtimepath:remove(plugin.dir)
      vim.opt.runtimepath:append(plugin.dir)
    end,
  },
  { "RRethy/base16-nvim", commit = "9c56a279357d39b8d2f07089d925ee9914572ba5", lazy = false, priority = 950 },
  {
    "tinted-theming/tinted-nvim",
    commit = "ee28e6f09e402839c129c9eea160472eab93c8f9",
    lazy = false,
    priority = 1000,
    main = "tinted-nvim",
    opts = { apply_scheme_on_startup = false },
  },
  { "RazikSF/lumina-themes", commit = "f3f63a599d81bcf3647e014b4f346ad5b1ae27ca", lazy = false, priority = 1000 },
  { "heritage-themes/heritage-themes.nvim", commit = "15c9dc660691cc03aa7d0e6d4c1d7f7f021a7815", lazy = false, priority = 1000 },
  { "diegoulloao/neofusion.nvim", commit = "c8ef24be527be37254bf8981fa3e6216dee4f8d8", lazy = false, priority = 1000 },
  { "ray-x/aurora", commit = "c3879c696ba7298e35b01ec612aa32523b152778", lazy = false, priority = 1000 },
  { "github-main-user/lytmode.nvim", commit = "9a75b45c61a5ff6e8c26f8e711cc8043060eeb35", lazy = false, priority = 1000 },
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
