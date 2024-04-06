return {
  "nvim-lualine/lualine.nvim",
  dependencies = {
    "nvim-tree/nvim-web-devicons",
    "nvim-treesitter/nvim-treesitter",
  },
  event = "VimEnter",
  config = function()
    local status_ok, lualine = pcall(require, "lualine")
    if not status_ok then
      return
    end

    local hide_in_width = function()
      return vim.fn.winwidth(0) > 80
    end

    local diagnostics = {
      "diagnostics",
      sources = { "nvim_diagnostic" },
      sections = { "error", "warn" },
      symbols = { error = " ", warn = " " },
      colored = false,
      update_in_insert = false,
      always_visible = true,
    }

    local diff = {
      "diff",
      colored = true,
      -- symbols = { added = " ", modified = " ", removed = " " }, -- changes diff symbols
      cond = hide_in_width,
    }

    local mode = {
      "mode",
      fmt = function(str)
        return "-- " .. str .. " --"
      end,
    }

    local filetype = {
      "filetype",
      icons_enabled = false,
      icon = nil,
    }

    local branch = {
      "branch",
      icons_enabled = true,
      icon = "",
    }

    local location = {
      "location",
      padding = 0,
    }

    local IS_WIDE = function()
      return vim.o.columns > 150
    end

    local IS_START = function()
      return vim.opt.filetype:get() == "alpha"
    end

    -- cool function for progress
    local progress = function()
      local current_line = vim.fn.line(".")
      local total_lines = vim.fn.line("$")
      local chars = { "__", "▁▁", "▂▂", "▃▃", "▄▄", "▅▅", "▆▆", "▇▇", "██" }
      local line_ratio = current_line / total_lines
      local index = math.ceil(line_ratio * #chars)
      return tostring(current_line) .. "/" .. tostring(total_lines)
      -- return chars[index]
    end

    local spaces = function()
      return "spaces: " .. vim.api.nvim_buf_get_option(0, "shiftwidth")
    end

    -- Color table for highlights
    local colors = {
      bg = "#202328",
      fg = "#bbc2cf",
      yellow = "#ECBE7B",
      cyan = "#008080",
      darkblue = "#081633",
      green = "#98be65",
      orange = "#FF8800",
      violet = "#a9a1e1",
      magenta = "#c678dd",
      blue = "#51afef",
      red = "#ec5f67",
    }

    local function separator()
      return "%="
    end

    local function lsp_client(msg)
      msg = msg or ""
      local buf_clients = vim.lsp.get_active_clients()
      if next(buf_clients) == nil then
        if type(msg) == "boolean" or #msg == 0 then
          return ""
        end
        return msg
      end

      local buf_ft = vim.bo.filetype
      local buf_client_names = {}

      -- add client
      for _, client in pairs(buf_clients) do
        if client.name ~= "null-ls" then
          table.insert(buf_client_names, client.name)
        end
      end

      -- add formatter
      local formatters = require("plugins.lsp.null-ls.formatters")
      local supported_formatters = formatters.list_registered(buf_ft)
      vim.list_extend(buf_client_names, supported_formatters)

      -- add linter
      local linters = require("plugins.lsp.null-ls.linters")
      local supported_linters = linters.list_registered(buf_ft)
      vim.list_extend(buf_client_names, supported_linters)

      -- add hover
      local hovers = require("plugins.lsp.null-ls.hovers")
      local supported_hovers = hovers.list_registered(buf_ft)
      vim.list_extend(buf_client_names, supported_hovers)

      -- add diagnostics
      local diagnostic = require("plugins.lsp.null-ls.diagnostics")
      local supported_diagnostics = diagnostic.list_registered(buf_ft)
      vim.list_extend(buf_client_names, supported_diagnostics)

      return "[" .. table.concat(buf_client_names, ", ") .. "]"
    end

    local function lsp_progress()
      if not rawget(vim, "lsp") then
        return ""
      end
      local messages = vim.lsp.util.get_progress_messages()
      local Lsp = vim.lsp.util.get_progress_messages()[1]
      if #messages == 0 then
        return ""
      end
      local status = {}
      for _, msg in pairs(messages) do
        local title = ""
        if msg.title then
          title = msg.title
        end
        table.insert(status, (msg.percentage or 0) .. "%% " .. title)
      end
      local msg = Lsp.message or ""
      local percentage = Lsp.percentage or ""
      local title = Lsp.title or ""
      local spinners = { "", "󰪞", "󰪟", "󰪠", "󰪢", "󰪣", "󰪤", "󰪥" }
      local ms = vim.loop.hrtime() / 1000000
      local frame = math.floor(ms / 120) % #spinners
      local content = string.format(" %%<%s %s %s (%s%%%%) ", spinners[frame + 1], title, msg, percentage)
      -- require("utils").info(content, "PROGRESS")
      -- return table.concat(status, "  ") .. " " .. spinners[frame + 1]
      return content
    end
    lualine.setup({
      options = {
        icons_enabled = true,
        theme = "auto",
        -- component_separators = { left = "", right = "" },
        -- component_separators = "│",
        component_separators = "",
        section_separators = { left = "", right = "" },
        -- section_separators = { left = "", right = "" },
        -- component_separators = { left = "", right = "" },
        -- section_separators = { left = "", right = "" },
        disabled_filetypes = { "alpha", "dashboard", "Outline" },
        always_divide_middle = true,
      },
      sections = {
        --+-------------------------------------------------+--
        --| A | B | C                             X | Y | Z |--
        --+-------------------------------------------------+--
        lualine_a = {
          {
            "mode",
            fmt = function(m)
              return IS_WIDE() and m or m:sub(1, 1)
            end,
            cond = function()
              return not IS_START()
            end,
            separator = { left = "" },
          },
        },
        lualine_b = { branch },
        lualine_c = {
          diff,
          -- add empty section to center filename
          {
            "%=",
            separator = "",
          },
          -- A hack to change the path type if the window gets too short. Lualine doesn't accept a function for the
          -- `path` option, so just swap out the entire component
          {
            "filename",
            path = 1, -- full file path
            color = { fg = "#d3d3d3", gui = "bold" },
            shorting_target = 30,
            cond = function()
              return IS_WIDE() and not IS_START()
            end,
          },
          {
            "filename",
            path = 0, -- just the filename
            color = { fg = "#d3d3d3", gui = "bold" },
            shorting_target = 30,
            cond = function()
              return not IS_WIDE() and not IS_START()
            end,
          },
        },
        lualine_x = {
          { lsp_progress },
          { lsp_client, icon = "", color = { fg = colors.violet, gui = "bold" } },
          --[[
        {
          function()
            local msg = "No Active Lsp"
            local buf_ft = vim.api.nvim_buf_get_option(0, "filetype")
            local clients = vim.lsp.get_active_clients()
            if next(clients) == nil then
              return msg
            end

            local client_names = {}
            local active_client = false
            for _, client in ipairs(clients) do
              local filetypes = client.config.filetypes
              if filetypes and vim.fn.index(filetypes, buf_ft) ~= -1 then
                active_client = true
                if not client_names[client.name] then
                  client_names[client.name] = 1
                end
              end
            end

            if active_client then
              local names = {}
              for name, _ in pairs(client_names) do
                table.insert(names, name)
              end
              return table.concat(names, ", ")
            end

            return "No Active Lsp"
          end,
          icon = " LSP:",
          color = { gui = "bold" },
          cond = function()
            return IS_WIDE() and not IS_START()
          end,
        },
        --]]
          "encoding",
          {
            "diagnostics",
            sources = { "nvim_diagnostic" },
          },
          "fileformat",
        },
        lualine_y = { "filetype", "progress" },
        lualine_z = { "location" },
      },
      inactive_sections = {
        lualine_a = {},
        lualine_b = {},
        lualine_c = { "filename" },
        lualine_x = {},
        lualine_y = {},
        lualine_z = { "location" },
      },
      -- tabline = {},
      extensions = {
        "aerial",
        "fugitive",
        "nvim-dap-ui",
        "nvim-tree",
        "quickfix",
      },
    })
  end
}
