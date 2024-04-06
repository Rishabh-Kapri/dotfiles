return {
  "ms-jpq/coq_nvim",
  branch = "coq",
  event = "InsertEnter",
  build = "COQdeps",
  dependencies = {
    { "ms-jpq/coq.artifacts",  branch = "artifacts" },
    { "ms-jpq/coq.thirdparty", branch = "3p" },
  },
  enabled = false,
  config = function()
    local coq = require "coq"
    coq.Now() -- Start coq

    -- 3party sources
    require "coq_3p" {
      { src = "nvimlua", short_name = "nLUA", conf_only = false }, -- Lua
      { src = "bc",      short_name = "MATH", precision = 6 },     -- Calculator
      {
        src = "repl",
        sh = "zsh",
        shell = { p = "perl", n = "node" },
        max_lines = 99,
        deadline = 500,
        unsafe = { "rm", "poweroff", "mv" },
      },
    }
  end
}
