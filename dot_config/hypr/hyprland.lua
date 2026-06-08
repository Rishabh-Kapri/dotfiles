-- Autostart
hl.on("hyprland.start", function()
  hl.exec_cmd("qs -c noctalia-shell")
end)

-- Configs
require("configs.look")
require("configs.animations")
require("configs.windowrules")
require("configs.input")
require("configs.keybinds")
require("configs.hyprland-gui")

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

-- source = colors.conf
--
-- ### PROGRAMS ###
-- $terminal = ghostty
-- $fileManager = nautilus
-- $menu = ~/.config/rofi/launchers/type-1/launcher.sh
--
-- ### AUTOSTART ###
-- exec-once = nm-applet
-- exec-once = awww-daemon
-- exec-once = blueman-applet
-- exec-once = qs -c noctalia-shell
--
-- ### LOOK ###
-- source= ~/.config/hypr/configs/look.conf
--
-- ### TAGS ###
-- # source= ~/.config/hypr/configs/tags.conf
--
-- ### ANIMATIONS ###
-- source= ~/.config/hypr/configs/animations.conf
--
-- ### WINDOWRULES AND LAYERRULES ###
-- source = ~/.config/hypr/configs/windowrules.conf
--
-- # See https://wiki.hyprland.org/Configuring/Dwindle-Layout/ for more
-- dwindle {
--     # pseudotile = true # Master switch for pseudotiling. Enabling is bound to mainMod + P in the keybinds section below
--     preserve_split = true # You probably want this
-- }
--
-- # See https://wiki.hyprland.org/Configuring/Master-Layout/ for more
-- master {
--     new_status = master
-- }
--
-- # https://wiki.hyprland.org/Configuring/Variables/#misc
-- misc {
--     # force_default_wallpaper = 0 # Set to 0 or 1 to disable the anime mascot wallpapers
--     disable_hyprland_logo = true # If true disables the random hyprland logo / anime girl background. :(
--     # vfr = true # save resources
-- }
--
-- # render {
-- # 	new_render_scheduling = true
-- # }
--
-- ### INPUT ###
-- source = ~/.config/hypr/configs/input.conf
--
-- ### KEYBINDS ###
-- source= ~/.config/hypr/configs/keybinds.conf
--
-- source = ~/.config/hypr/hyprland-gui.conf
