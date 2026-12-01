local M = {}

function M.setup()
  if vim.env.TERM ~= "xterm-ghostty" or vim.env.TMUX or vim.env.STY or not vim.api.nvim_ui_send then return end

  local config = vim.fn.stdpath("config")
  local file = io.open(config .. "/ghostty/nvim-grid.png", "rb")
  if not file then return end
  local data = file:read("*a")
  file:close()
  local image = vim.base64.encode(data)
  local image_id = vim.uv.os_getpid()
  local esc = string.char(27)
  local function graphics(command)
    return esc .. "_G" .. command .. esc .. string.char(92)
  end
  local delete = graphics(("a=d,d=I,i=%d,q=2"):format(image_id))
  local group = vim.api.nvim_create_augroup("WorkstationGraphPaper", { clear = true })
  local pending, paused = false, false
  local last_layout, refresh
  local function draw(force)
    if paused then return end
    refresh = refresh or force
    if pending then return end
    pending = true
    vim.defer_fn(function()
      pending = false
      if paused or type(vim.v.exiting) == "number" then return end
      if not vim.iter(vim.api.nvim_list_uis()):any(function(ui) return ui.stdout_tty end) then return end

      local positions = {}
      local tabpage = vim.api.nvim_get_current_tabpage()
      for _, win in ipairs(vim.api.nvim_tabpage_list_wins(tabpage)) do
        local buf = vim.api.nvim_win_get_buf(win)
        local config = vim.api.nvim_win_get_config(win)
        if config.relative == "" and not config.external and vim.bo[buf].buftype == "" then
          local info = vim.fn.getwininfo(win)[1]
          if info and info.width > info.textoff and info.height > 0 then
            positions[#positions + 1] = {
              info.winrow + info.winbar,
              info.wincol + info.textoff,
              info.width - info.textoff,
              info.height,
            }
          end
        end
      end
      -- Popup windows and buffers can change without moving the code panes.
      local layout = vim.json.encode(positions)
      if layout == last_layout and not refresh then return end
      last_layout, refresh = layout, false
      if #positions == 0 then
        vim.api.nvim_ui_send(delete)
        return
      end

      local header = ("a=t,f=100,q=2,i=%d,"):format(image_id)
      local output = { delete, esc .. "7" }
      for i = 1, #image, 4096 do
        local more = i + 4096 <= #image and "1" or "0"
        output[#output + 1] = graphics(header .. "m=" .. more .. ";" .. image:sub(i, i + 4095))
        header = ""
      end
      -- Each placement starts after the gutter and ends before the status line.
      for placement, position in ipairs(positions) do
        local row, col, columns, rows = unpack(position)
        output[#output + 1] = ("%s[%d;%dH"):format(esc, row, col)
        -- Crop the square atlas to the pane's aspect ratio before Ghostty scales it.
        -- Monospace terminal cells are approximately twice as tall as they are wide.
        local width, height = columns * 8, rows * 16
        local scale = math.min(1, 2048 / math.max(width, height))
        output[#output + 1] = graphics(("a=p,q=2,i=%d,p=%d,c=%d,r=%d,w=%d,h=%d,z=-1,C=1"):format(
          image_id, placement, columns, rows, math.floor(width * scale), math.floor(height * scale)
        ))
      end
      output[#output + 1] = esc .. "8"
      vim.api.nvim_ui_send(table.concat(output))
    end, 100)
  end

  vim.api.nvim_create_autocmd({
    "WinResized", "WinNew", "WinClosed", "TabEnter", "BufWinEnter", "FocusGained",
  }, {
    group = group,
    callback = function() draw(false) end,
  })
  vim.api.nvim_create_autocmd({ "UIEnter", "VimResized", "ColorScheme" }, {
    group = group,
    callback = function() draw(true) end,
  })
  vim.api.nvim_create_autocmd("VimResume", {
    group = group,
    callback = function()
      paused = false
      draw(true)
    end,
  })
  vim.api.nvim_create_autocmd({ "VimLeavePre", "VimSuspend" }, {
    group = group,
    callback = function()
      paused = true
      vim.api.nvim_ui_send(delete)
    end,
  })
end

return M
