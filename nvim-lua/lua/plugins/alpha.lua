return {
  "goolord/alpha-nvim",
  config = function()
    local dashboard = require("alpha.themes.dashboard")
    local function header()
      return {
        [[                                                                                                                                                   ]],
        [[                                            iiii                                                       kkkkkkkk                 222222222222222    ]],
        [[                                           i::::i                                                      k::::::k                2:::::::::::::::22  ]],
        [[                                            iiii                                                       k::::::k                2::::::222222:::::2 ]],
        [[                                                                                                       k::::::k                2222222     2:::::2 ]],
        [[  nnnn  nnnnnnnn vvvvvvv           vvvvvvviiiiiii    mmmmmmm    mmmmmmm           mmmmmmm    mmmmmmm    k:::::k    kkkkkkk                 2:::::2 ]],
        [[  n:::nn::::::::nnv:::::v         v:::::v i:::::i  mm:::::::m  m:::::::mm       mm:::::::m  m:::::::mm  k:::::k   k:::::k                  2:::::2 ]],
        [[  n::::::::::::::nnv:::::v       v:::::v   i::::i m::::::::::mm::::::::::m     m::::::::::mm::::::::::m k:::::k  k:::::k                2222::::2  ]],
        [[  nn:::::::::::::::nv:::::v     v:::::v    i::::i m::::::::::::::::::::::m     m::::::::::::::::::::::m k:::::k k:::::k            22222::::::22   ]],
        [[    n:::::nnnn:::::n v:::::v   v:::::v     i::::i m:::::mmm::::::mmm:::::m     m:::::mmm::::::mmm:::::m k::::::k:::::k           22::::::::222     ]],
        [[    n::::n    n::::n  v:::::v v:::::v      i::::i m::::m   m::::m   m::::m     m::::m   m::::m   m::::m k:::::::::::k           2:::::22222        ]],
        [[    n::::n    n::::n   v:::::v:::::v       i::::i m::::m   m::::m   m::::m     m::::m   m::::m   m::::m k:::::::::::k          2:::::2             ]],
        [[    n::::n    n::::n    v:::::::::v        i::::i m::::m   m::::m   m::::m     m::::m   m::::m   m::::m k::::::k:::::k         2:::::2             ]],
        [[    n::::n    n::::n     v:::::::v        i::::::im::::m   m::::m   m::::m     m::::m   m::::m   m::::mk::::::k k:::::k        2:::::2       222222]],
        [[    n::::n    n::::n      v:::::v         i::::::im::::m   m::::m   m::::m     m::::m   m::::m   m::::mk::::::k  k:::::k       2::::::2222222:::::2]],
        [[    n::::n    n::::n       v:::v          i::::::im::::m   m::::m   m::::m     m::::m   m::::m   m::::mk::::::k   k:::::k      2::::::::::::::::::2]],
        [[    nnnnnn    nnnnnn        vvv           iiiiiiiimmmmmm   mmmmmm   mmmmmm     mmmmmm   mmmmmm   mmmmmmkkkkkkkk    kkkkkkk     22222222222222222222]],
      }
    end

    dashboard.section.header.val = header()

    dashboard.section.buttons.val = {
      dashboard.button("e", "  New file", ":ene <BAR> startinsert <CR>"),
      dashboard.button("c", "  Configuration", ":e $MYVIMRC <CR>"),
      dashboard.button("q", "  Quit Neovim", ":qa<CR>"),
    }

    dashboard.section.footer.opts.hl = "Constant"
    dashboard.section.header.opts.hl = "Include"
    dashboard.section.buttons.opts.hl = "Function"
    dashboard.section.buttons.opts.hl_shortcut = "Type"
    dashboard.opts.opts.noautocmd = true

    require("alpha").setup(dashboard.opts)

    vim.api.nvim_create_autocmd("User", {
      pattern = "LazyVimStarted",
      callback = function()
        local stats = require("lazy").stats()
        local ms = (math.floor(stats.startuptime * 100 + 0.5) / 100)

        -- local now = os.date "%d-%m-%Y %H:%M:%S"
        local version = "   v" .. vim.version().major .. "." .. vim.version().minor .. "." .. vim.version().patch
        local fortune = require "alpha.fortune"
        local quote = table.concat(fortune(), "\n")
        local plugins = "⚡Neovim loaded " .. stats.count .. " plugins in " .. ms .. "ms"
        local footer = "\t" .. version .. "\t" .. plugins .. "\n" .. quote
        dashboard.section.footer.val = footer
        pcall(vim.cmd.AlphaRedraw)
      end,
    })
  end
}
