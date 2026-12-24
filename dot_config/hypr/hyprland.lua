-- Autostart
hl.on("hyprland.start", function()
  hl.exec_cmd(require("configs.noctalia").start)
  hl.exec_cmd("systemctl --user import-environment WAYLAND_DISPLAY XDG_CURRENT_DESKTOP")
  hl.exec_cmd("dbus-update-activation-environment --systemd WAYLAND_DISPLAY XDG_CURRENT_DESKTOP XDG_SESSION_TYPE")
  hl.exec_cmd("systemctl --user start hyprland-session.target")
  hl.exec_cmd("ibus-daemon -drx")
end)

-- Configs
require("configs.look")
require("configs.animations")
require("configs.windowrules")
require("configs.input")
require("configs.keybinds")
require("configs.tags")

-- Layouts
hl.config({
  dwindle = {
    preserve_split = true,
  },
  master = {
    new_status = "master",
  },
  misc = {
    disable_hyprland_logo = true,
  },
})

-- Monitors and other per-computer settings
require("configs.machine")

hl.env("GDK_SCALE", "1")
hl.env("XCURSOR_SIZE", "24")
