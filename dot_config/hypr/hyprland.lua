-- Autostart
hl.on("hyprland.start", function()
  hl.exec_cmd("qs -c noctalia-shell")
  hl.exec_cmd("dbus-update-activation-environment --systemd WAYLAND_DISPLAY XDG_CURRENT_DESKTOP")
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
