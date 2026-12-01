" Upstream ships an empty :colorscheme entry; load its Lua theme here
" so the picker, previews, and saved selection all use the same entry point.
lua << EOF
if vim.o.background ~= "dark" then
  vim.g.colors_name = nil
  vim.o.background = "dark"
end
vim.cmd.highlight("clear")

-- Reapply highlights when returning to Cobalt2 after previewing another theme.
for name in pairs(package.loaded) do
  if name == "cobalt2" or name:match("^cobalt2%.") then package.loaded[name] = nil end
end
require("cobalt2")
vim.o.termguicolors = true
vim.g.colors_name = "cobalt2"
EOF
