function DisablePluginInDir()
  local current_dir = vim.fn.getcwd()
  print(current_dir)
  local is_personal_dir = current_dir:find("^" .. "~/personal") == 1
      or current_dir:find("^" .. "~/.config")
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
      disable_keymaps = true,            -- manage keymaps manually so <Tab> in normal mode still navigates buffers
      condition = function()
        return false
      end, -- condition to check for stopping supermaven, `true` means to stop supermaven when the condition is true.
    })

    local suggestion = require("supermaven-nvim.completion_preview")
    -- Accept suggestion only in insert mode, leaving normal-mode <Tab> free for buffer navigation
    -- on_accept_suggestion already falls back to <Tab> if no suggestion is active
    vim.keymap.set("i", "<Tab>", suggestion.on_accept_suggestion,
      { noremap = true, silent = true, desc = "Accept Supermaven suggestion" })
    vim.keymap.set("i", "<C-]>", suggestion.on_dispose_inlay,
      { noremap = true, silent = true, desc = "Clear Supermaven suggestion" })
    vim.keymap.set("i", "<C-j>", suggestion.on_accept_suggestion_word,
      { noremap = true, silent = true, desc = "Accept Supermaven word" })
  end,
}
