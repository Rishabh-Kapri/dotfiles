return {
  "TimUntersberger/neogit",
  dependencies = {
    "nvim-lua/plenary.nvim",
  },
  config = function()
    local status_ok, neogit = pcall(require, "neogit")
    if not status_ok then
      return
    end
    neogit.setup {}
  end
}
