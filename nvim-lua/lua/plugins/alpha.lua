local M = {}

function M.setup()
  local status_ok, alpha = pcall(require, "alpha")
  if not status_ok then
    return
  end

  local dashboard = require "alpha.themes.dashboard"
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

  local function footer()
    -- Number of plugins
    local total_plugins = #vim.tbl_keys(packer_plugins)
    local datetime = os.date "%d-%m-%Y  %H:%M:%S"
    local plugins_text = "\t" .. total_plugins .. " plugins  " .. datetime

    -- Quote
    local fortune = require "alpha.fortune"
    local quote = table.concat(fortune(), "\n")

    return plugins_text .. "\n" .. quote
  end

  dashboard.section.footer.val = footer()

  dashboard.section.footer.opts.hl = "Constant"
  dashboard.section.header.opts.hl = "Include"
  dashboard.section.buttons.opts.hl = "Function"
  dashboard.section.buttons.opts.hl_shortcut = "Type"
  dashboard.opts.opts.noautocmd = true

  alpha.setup(dashboard.opts)
end

return M