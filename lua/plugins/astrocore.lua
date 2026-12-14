-- AstroCore provides a central place to modify mappings, vim options, autocommands, and more!
-- Configuration documentation can be found with `:h astrocore`
-- NOTE: We highly recommend setting up the Lua Language Server (`:LspInstall lua_ls`)
--       as this provides autocomplete and documentation while editing

---@type LazySpec
return {
  "AstroNvim/astrocore",
  ---@type AstroCoreOpts
  opts = {
    -- Configure core features of AstroNvim
    features = {
      large_buf = { size = 1024 * 256, lines = 10000 }, -- set global limits for large files for disabling features like treesitter
      autopairs = true, -- enable autopairs at start
      cmp = true, -- enable completion at start
      diagnostics = { virtual_text = true, virtual_lines = false }, -- diagnostic settings on startup
      highlighturl = true, -- highlight URLs at start
      notifications = true, -- enable notifications at start
    },
    -- Diagnostics configuration (for vim.diagnostics.config({...})) when diagnostics are on
    diagnostics = {
      virtual_text = true,
      underline = true,
    },
    -- passed to `vim.filetype.add`
    filetypes = {
      -- see `:h vim.filetype.add` for usage
      extension = {
        foo = "fooscript",
      },
      filename = {
        [".foorc"] = "fooscript",
      },
      pattern = {
        [".*/etc/foo/.*"] = "fooscript",
      },
    },
    -- vim options can be configured here
    options = {
      opt = { -- vim.opt.<key>
        relativenumber = true, -- sets vim.opt.relativenumber
        number = true, -- sets vim.opt.number
        spell = false, -- sets vim.opt.spell
        signcolumn = "yes", -- sets vim.opt.signcolumn to yes
        wrap = false, -- sets vim.opt.wrap
      },
      g = { -- vim.g.<key>
        -- configure global vim variables (vim.g)
        -- NOTE: `mapleader` and `maplocalleader` must be set in the AstroNvim opts or before `lazy.setup`
        -- This can be found in the `lua/lazy_setup.lua` file
      },
    },
    -- Mappings can be configured through AstroCore as well.
    -- NOTE: keycodes follow the casing in the vimdocs. For example, `<Leader>` must be capitalized
    mappings = {
      -- first key is the mode
      n = {
        ["<Leader>ft"] = {
          function()
            local theme_file = vim.fn.stdpath("state") .. "/colorscheme"
            require("snacks").picker.colorschemes({
              finder = function()
                local allowed = require("workstation_themes")
                local themes = require("snacks.picker.source.vim").colorschemes()
                local seen = {}
                return vim.tbl_filter(function(item)
                  local name = item.text
                  if not allowed[name] or seen[name] then return false end
                  seen[name] = true
                  return true
                end, themes)
              end,
              confirm = function(picker, item)
                local name = item and item.text
                if not (name and require("workstation_themes")[name]) then
                  picker:close()
                  return
                end
                picker.preview.state.colorscheme = nil
                picker:close()
                vim.schedule(function()
                  local ok = pcall(vim.cmd.colorscheme, name)
                  if not ok then
                    vim.notify("Could not load theme: " .. name, vim.log.levels.ERROR)
                  elseif vim.fn.writefile({ name }, theme_file) ~= 0 then
                    vim.notify("Theme applied but could not be saved", vim.log.levels.ERROR)
                  end
                end)
              end,
            })
          end,
          desc = "Choose and save theme",
        },
        ["<Leader>fF"] = {
          function()
            local fonts = {
              { label = "Hurmit", family = "Hurmit Nerd Font Mono" },
              { label = "Maple Mono", family = "Maple Mono NF" },
              { label = "0xProto", family = "0xProto Nerd Font Mono" },
              { label = "Fira Code", family = "FiraCode Nerd Font Mono" },
              { label = "JetBrains Mono", family = "JetBrainsMono Nerd Font Mono" },
            }
            vim.ui.select(fonts, {
              prompt = "Choose Ghostty font",
              format_item = function(item) return item.label end,
            }, function(choice)
              if not choice then return end
              local font = choice.family
              local path = vim.fn.expand("~/.config/ghostty/config")
              local lines = vim.fn.readfile(path)
              local found = false
              for i, line in ipairs(lines) do
                if line:match("^font%-family%s*=") then
                  lines[i] = "font-family = " .. string.format("%q", font)
                  found = true
                  break
                end
              end
              if not found then table.insert(lines, "font-family = " .. string.format("%q", font)) end
              if vim.fn.writefile(lines, path) ~= 0 then
                vim.notify("Could not save Ghostty font", vim.log.levels.ERROR)
                return
              end
              vim.fn.system({ "systemctl", "--user", "reload", "app-com.mitchellh.ghostty.service" })
              if vim.v.shell_error == 0 then
                vim.notify("Previewing " .. font)
              else
                vim.notify("Font saved; press Ctrl+Shift+, in Ghostty to reload", vim.log.levels.WARN)
              end
            end)
          end,
          desc = "Preview Ghostty font",
        },
        -- second key is the lefthand side of the map

        -- navigate buffer tabs
        ["]b"] = { function() require("astrocore.buffer").nav(vim.v.count1) end, desc = "Next buffer" },
        ["[b"] = { function() require("astrocore.buffer").nav(-vim.v.count1) end, desc = "Previous buffer" },

        -- mappings seen under group name "Buffer"
        ["<Leader>bd"] = {
          function()
            require("astroui.status.heirline").buffer_picker(
              function(bufnr) require("astrocore.buffer").close(bufnr) end
            )
          end,
          desc = "Close buffer from tabline",
        },

        -- tables with just a `desc` key will be registered with which-key if it's installed
        -- this is useful for naming menus
        -- ["<Leader>b"] = { desc = "Buffers" },

        -- setting a mapping to false will disable it
        -- ["<C-S>"] = false,
      },
    },
  },
}
