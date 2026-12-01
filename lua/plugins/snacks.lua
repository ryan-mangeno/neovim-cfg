---@type LazySpec
return {
  "folke/snacks.nvim",
  opts = {
    indent = {
      enabled = true,
      indent = { enabled = false },
      scope = { enabled = true, only_current = true, hl = "DiagnosticInfo" },
    },
  },
}
