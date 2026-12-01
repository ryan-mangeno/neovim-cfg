return {
  "akinsho/toggleterm.nvim",
  opts = function(_, opts)
    local on_create = opts.on_create
    opts.on_create = function(term)
      if on_create then on_create(term) end
      vim.keymap.set("t", "<Esc><Esc>", [[<C-\><C-n><Cmd>ToggleTerm<CR>]], {
        buffer = term.bufnr,
        desc = "Close floating terminal",
      })
    end
  end,
}
