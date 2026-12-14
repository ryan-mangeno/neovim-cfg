-- AstroUI provides the basis for configuring the AstroNvim User Interface
-- Configuration documentation can be found with `:h astroui`
-- NOTE: We highly recommend setting up the Lua Language Server (`:LspInstall lua_ls`)
--       as this provides autocomplete and documentation while editing

-- Set dark before these schemes load so switching from Latte cannot
-- inherit a light background or reload the previous Catppuccin variant.
local theme_group = vim.api.nvim_create_augroup("WorkstationThemes", { clear = true })
vim.api.nvim_create_autocmd("ColorSchemePre", {
  group = theme_group,
  pattern = {
    "nord", "kanagawa-wave", "fluoromachine", "synth", "silkcircuit",
    "neofusion", "aurora", "lytmode",
  },
  callback = function()
    if vim.o.background == "dark" then return end
    vim.g.colors_name = nil
    vim.o.background = "dark"
  end,
})
-- Synth leaves the existing highlights and active scheme name in place.
vim.api.nvim_create_autocmd("ColorSchemePre", {
  group = theme_group,
  pattern = "synth",
  callback = function() vim.cmd.highlight("clear") end,
})
vim.api.nvim_create_autocmd("ColorScheme", {
  group = theme_group,
  pattern = "synth",
  callback = function() vim.g.colors_name = "synth" end,
})

-- Keep the last colorscheme chosen from the theme picker across restarts.
local theme_file = vim.fn.stdpath("state") .. "/colorscheme"
local saved_theme = vim.fn.filereadable(theme_file) == 1 and vim.fn.readfile(theme_file)[1] or nil

if not (saved_theme and require("workstation_themes")[saved_theme]) then
  saved_theme = "catppuccin-latte"
end

---@type LazySpec
return {
  "AstroNvim/astroui",
  ---@type AstroUIOpts
  opts = {
    -- change colorscheme
    colorscheme = saved_theme,
    -- Icons can be configured throughout the interface
    icons = {
      -- configure the loading of the lsp in the status line
      LSPLoading1 = "⠋",
      LSPLoading2 = "⠙",
      LSPLoading3 = "⠹",
      LSPLoading4 = "⠸",
      LSPLoading5 = "⠼",
      LSPLoading6 = "⠴",
      LSPLoading7 = "⠦",
      LSPLoading8 = "⠧",
      LSPLoading9 = "⠇",
      LSPLoading10 = "⠏",
    },
  },
}
