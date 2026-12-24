-- Laptop: external monitor on the left, built-in screen on the right
hl.monitor({ output = "HDMI-A-1", mode = "2560x1440@120", position = "0x0", scale = 1 })
hl.monitor({ output = "eDP-1", mode = "2560x1440@165", position = "2560x0", scale = 1 })

-- Keep workspaces 1-5 on the external monitor
for i = 1, 5 do
  hl.workspace_rule({ workspace = tostring(i), monitor = "HDMI-A-1", persistent = true })
end

-- Move the active window between monitors
hl.bind("SUPER + SHIFT + 1", hl.dsp.window.move({ monitor = "HDMI-A-1" }))
hl.bind("SUPER + SHIFT + 2", hl.dsp.window.move({ monitor = "eDP-1" }))
