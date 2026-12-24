-- Noctalia 5
-- Screenshots: clipboard only
hl.bind("CTRL + SHIFT + 3", hl.dsp.exec_cmd("noctalia msg screenshot-fullscreen"))
hl.bind("CTRL + SHIFT + 4", hl.dsp.exec_cmd("noctalia msg screenshot-region"))
-- Same with ALT: also save to ~/Pictures/Screenshots
hl.bind("CTRL + ALT + SHIFT + 3", hl.dsp.exec_cmd("noctalia msg screenshot-fullscreen --save-to-file --no-pipe-to-command"))
hl.bind("CTRL + ALT + SHIFT + 4", hl.dsp.exec_cmd("noctalia msg screenshot-region --save-to-file --no-pipe-to-command"))

-- Blur
hl.layer_rule({
  match = { namespace = "^noctalia-(bar-.+|notification|dock|panel|attached-panel|osd|window-switcher)$" },
  blur = true,
  ignore_alpha = 0.5,
  no_anim = true,
})

return {
  start = "noctalia",
  launcher = "noctalia msg panel-toggle launcher",
}
