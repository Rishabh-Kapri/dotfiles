return {
  "nvim-telescope/telescope.nvim",
  lazy = true,
  cmd = { "Telescope" },
  keys = {
    { "<leader>f", "<leader>s", desc = "Telescope" },
  },
  dependencies = {
    "nvim-lua/popup.nvim",
    "nvim-lua/plenary.nvim",
    { "nvim-telescope/telescope-fzf-native.nvim", build = "make" },
    "nvim-telescope/telescope-project.nvim",
    "cljoly/telescope-repo.nvim",
    "nvim-telescope/telescope-file-browser.nvim",
    {
      "ahmedkhalf/project.nvim",
      config = function()
        require("project_nvim").setup({})
      end,
    },
    "plenary.nvim",
    "popup.nvim",
    "telescope-fzf-native.nvim",
    "telescope-project.nvim",
    "telescope-repo.nvim",
    "telescope-file-browser.nvim",
    "project.nvim",
    -- "trouble.nvim",
  },
  config = function()
    -- Custom actions
    local transform_mod = require("telescope.actions.mt").transform_mod
    local nvb_actions = transform_mod({
      file_path = function(prompt_bufnr)
        -- Get selected entry and the file full path
        local content = require("telescope.actions.state").get_selected_entry()
        local full_path = content.cwd .. require("plenary.path").path.sep .. content.value

        -- Yank the path to unnamed register
        vim.fn.setreg('"', full_path)

        -- Close the popup
        require("utils").info("File path is yanked ")
        require("telescope.actions").close(prompt_bufnr)
      end,
    })
    local actions = require("telescope.actions")
    local telescope = require("telescope")

    -- Custom previewer - skips binary files and files > 500kb
    local previewers = require("telescope.previewers")
    local Job = require("plenary.job")
    local preview_maker = function(filepath, bufnr, opts)
      filepath = vim.fn.expand(filepath)

      Job:new({
        command = "file",
        args = { "--mime-type", "-b", filepath },
        on_exit = function(j)
          local result = j:result()[1]
          if not result then
            return
          end

          local mime_type = vim.split(result, "/")[1]

          if mime_type == "text" then
            -- Check file size synchronously
            local stat = vim.loop.fs_stat(filepath)
            if not stat then
              return
            end

            if stat.size > 500000 then
              vim.schedule(function()
                vim.api.nvim_buf_set_lines(bufnr, 0, -1, false, { "FILE TOO LARGE" })
              end)
            else
              vim.schedule(function()
                previewers.buffer_previewer_maker(filepath, bufnr, opts)
              end)
            end
          else
            vim.schedule(function()
              vim.api.nvim_buf_set_lines(bufnr, 0, -1, false, { "BINARY FILE" })
            end)
          end
        end,
      }):start() -- Changed from :sync() to :start()
    end

    telescope.setup({
      defaults = {
        prompt_prefix = "   ",
        selection_caret = "  ",
        entry_prefix = "  ",
        multi_icon = " ",
        hl_result_eol = true,
        results_title = "",
        windblend = 0,
        wrap_results = true,
        selection_strategy = "reset",
        sort_mru = true,
        sorting_strategy = "ascending",
        layout_strategy = "horizontal",
        layout_config = {
          horizontal = {
            prompt_position = "top",
            preview_width = 0.55,
            results_width = 0.8,
          },
          vertical = {
            mirror = false,
          },
          width = 0.87,
          height = 0.80,
          preview_cutoff = 120,
        },
        color_devicons = true,
        borderchars = { "─", "│", "─", "│", "╭", "╮", "╯", "╰" },
        mappings = {
          i = {
            ["<C-j>"] = actions.move_selection_next,
            ["<C-k>"] = actions.move_selection_previous,
            ["<C-n>"] = actions.cycle_history_next,
            ["<C-p>"] = actions.cycle_history_prev,
          },
          n = {
            ["q"] = require("telescope.actions").close,
          },
        },
        pickers = {
          find_files = {
            theme = "ivy",
            mappings = {
              n = {
                ["y"] = nvb_actions.file_path,
              },
              i = {
                ["<C-y>"] = nvb_actions.file_path,
              },
            },
          },
        },
      },
    })

    telescope.load_extension("fzf")
    telescope.load_extension("project") -- telescope-project.nvim
    telescope.load_extension("repo")
    telescope.load_extension("file_browser")
    telescope.load_extension("projects") -- project.nvim
  end,
}
