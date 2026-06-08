local mainMod = "SUPER"

local terminal = "ghostty"
local fileManager = "nautilus"
local menu = "qs -c noctalia-shell ipc call launcher toggle"
local scripts = os.getenv("HOME") .. "/.config/hypr/scripts"

-- Terminal, launcher, close window
hl.bind("CTRL + ALT + T", hl.dsp.exec(terminal))
hl.bind("CTRL + ALT + L", hl.dsp.exec(menu))
hl.bind(mainMod .. " + Q", hl.dsp.killactive())

-- Workspaces - Alt + 1..5
for i = 1, 5 do
  hl.bind("ALT + " .. i, hl.dsp.workspace(i))
  hl.bind(mainMod .. " + " .. i, hl.dsp.movetoworkspace(i))
end

-- Focus - Super + hjkl
hl.bind(mainMod .. " + H", hl.dsp.movefocus("l"))
hl.bind(mainMod .. " + J", hl.dsp.movefocus("d"))
hl.bind(mainMod .. " + K", hl.dsp.movefocus("u"))
hl.bind(mainMod .. " + L", hl.dsp.movefocus("r"))

-- Toggle floating, fullscreen
hl.bind(mainMod .. " + SHIFT + F", hl.dsp.togglefloating())
hl.bind(mainMod .. " + F", hl.dsp.fullscreen())

-- Move/resize windows with mainMod + LMB/RMB and dragging
hl.bindm(mainMod .. " + mouse:272", hl.dsp.movewindow(), { mouse = true })
hl.bindm(mainMod .. " + mouse:273", hl.dsp.resizewindow(), { mouse = true })

-- Screenshots/recording
hl.bind(mainMod .. " + CTRL + SHIFT + 3", hl.dsp.exec(scripts .. "/screenshot.sh full")) -- Screenshot full
hl.bind(mainMod .. " + CTRL + SHIFT + 4", hl.dsp.exec(scripts .. "/screenshot.sh"))      -- Screenshot region
hl.bind(mainMod .. " + CTRL + SHIFT + 5", hl.dsp.exec(scripts .. "/screenrecord.sh"))    -- Screen recording
