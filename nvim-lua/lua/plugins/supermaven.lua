function DisablePluginInDir()
  local current_dir = vim.fn.getcwd()
  print(current_dir)
  local is_personal_dir = current_dir:find("^" .. "/home/gh05t/personal") == 1
      or current_dir:find("^" .. "/home/gh05t/.config")
  if is_personal_dir then
    return false
  else
    return true
  end
end

return {
  "supermaven-inc/supermaven-nvim",
  enabled = true,
  config = function()
    require("supermaven-nvim").setup({
      keymaps = {
        accept_suggestion = "<Tab>",
        clear_suggestion = "<C-]>",
        accept_word = "<C-j>",
      },
      ignore_filetypes = { cpp = true }, -- or { "cpp", }
      color = {
        suggestion_color = "#999999",
        cterm = 244,
      },
      log_level = "info",                -- set to "off" to disable logging completely
      disable_inline_completion = false, -- disables inline completion for use with cmp
      disable_keymaps = false,           -- disables built in keymaps for more manual control
      condition = function()
        return false
      end, -- condition to check for stopping supermaven, `true` means to stop supermaven when the condition is true.
    })
  end,
}
