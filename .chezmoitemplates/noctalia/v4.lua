-- Noctalia 4 (Quickshell)
local scripts = os.getenv("HOME") .. "/.config/hypr/scripts"

hl.bind("CTRL + SHIFT + 3", hl.dsp.exec_cmd("qs -c noctalia-shell ipc call plugin:screenshot takeScreenshot region"))
hl.bind("SUPER + SHIFT + S", hl.dsp.exec_cmd(scripts .. "/screenshot.sh full"))
hl.bind("SUPER + SHIFT + D", hl.dsp.exec_cmd(scripts .. "/screenshot.sh"))
hl.bind("SUPER + SHIFT + R", hl.dsp.exec_cmd(scripts .. "/screenrecord.sh"))

-- Blur
hl.layer_rule({ match = { namespace = "noctalia" }, blur = true, ignore_alpha = 0.5 })

return {
  start = "qs -c noctalia-shell",
  launcher = "qs -c noctalia-shell ipc call launcher toggle",
}
