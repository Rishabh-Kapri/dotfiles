local M = {}

function M.find_files()
  require("mini.pick").builtin.files()
end

function M.find_dotfiles()
  local result = vim.system({ "chezmoi", "source-path" }, { text = true }):wait()
  if result.code ~= 0 then
    vim.notify("Could not locate chezmoi source: " .. (result.stderr or ""), vim.log.levels.ERROR)
    return
  end
  require("mini.pick").builtin.files(nil, { source = { cwd = vim.trim(result.stdout), name = "Dotfiles" } })
end

return M
