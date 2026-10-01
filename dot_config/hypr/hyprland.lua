-- Autostart
hl.on("hyprland.start", function()
  hl.exec_cmd("qs -c noctalia-shell")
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

hl.monitor({ output = "HDMI-A-1", mode = "2560x1440@120", position = "0x0", scale = 1 })
hl.monitor({ output = "eDP-1", mode = "2560x1440@165", position = "2560x0", scale = 1 })

hl.env("GDK_SCALE", "1")
hl.env("XCURSOR_SIZE", "24")
