local mainMod = "SUPER"

local terminal = "ghostty"
local fileManager = "nautilus"
local menu = "qs -c noctalia-shell ipc call launcher toggle"
local scripts = os.getenv("HOME") .. "/.config/hypr/scripts"

-- Terminal, launcher, close window
hl.bind("CTRL + ALT + T", hl.dsp.exec_cmd(terminal))
hl.bind("CTRL + ALT + L", hl.dsp.exec_cmd(menu))
hl.bind(mainMod .. " + Q", hl.dsp.window.close())

-- Workspaces - Alt + 1..5
for i = 1, 5 do
  hl.workspace_rule({
    workspace = tostring(i),
    monitor = "HDMI-A-1",
    persistent = true,
  })
  hl.bind("ALT + " .. i, hl.dsp.focus({ workspace = i }))
  hl.bind(mainMod .. " + " .. i, hl.dsp.window.move({ workspace = i }))
end

-- Focus - Super + hjkl
hl.bind(mainMod .. " + H", hl.dsp.focus({ direction = "left" }))
hl.bind(mainMod .. " + J", hl.dsp.focus({ direction = "down" }))
hl.bind(mainMod .. " + K", hl.dsp.focus({ direction = "up" }))
hl.bind(mainMod .. " + L", hl.dsp.focus({ direction = "right" }))

-- Toggle floating, fullscreen
hl.bind(mainMod .. " + SHIFT + F", hl.dsp.window.float({ action = "toggle" }))
hl.bind(mainMod .. " + F", hl.dsp.window.fullscreen({ action = "toggle" }))

-- Move/resize windows with mainMod + LMB/RMB and dragging
hl.bind(mainMod .. " + mouse:272", hl.dsp.window.drag(), { mouse = true })
hl.bind(mainMod .. " + mouse:273", hl.dsp.window.resize(), { mouse = true })

-- Screenshots/recording
hl.bind("CTRL + SHIFT + 3", hl.dsp.exec_cmd("qs -c noctalia-shell ipc call plugin:screenshot takeScreenshot region"))
hl.bind(mainMod .. " + SHIFT + S", hl.dsp.exec_cmd(scripts .. "/screenshot.sh full"))
hl.bind(mainMod .. " + SHIFT + D", hl.dsp.exec_cmd(scripts .. "/screenshot.sh"))
hl.bind(mainMod .. " + SHIFT + R", hl.dsp.exec_cmd(scripts .. "/screenrecord.sh"))
hl.bind(mainMod .. " + SHIFT + P", hl.dsp.exec_cmd(scripts .. "/capture_menu.sh"))

-- Move windows
hl.bind(mainMod .. " + SHIFT + 1", hl.dsp.window.move({ monitor = "HDMI-A-1" }))
hl.bind(mainMod .. " + SHIFT + 2", hl.dsp.window.move({ monitor = "eDP-1" }))
