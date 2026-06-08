-- Blur
hl.window_rule({ match = { tag = "multimedia_video" }, no_blur = true, opacity = 1.0 })

-- Opacity
hl.window_rule({ match = { tag = "settings" }, opacity = "0.8" })
hl.window_rule({ match = { class = "^(org.gnome.Nautilus)$" }, opacity = "0.8" })
hl.window_rule({ match = { class = "^(gedit|org.gnome.TextEditor|mousepad)$" }, opacity = "0.9" })
hl.window_rule({ match = { class = "^(org.pulseaudio.pavucontrol)$" }, opacity = "0.9" })
hl.window_rule({ match = { class = "^(kitty)$" }, opacity = "0.9" })
hl.window_rule({ match = { class = "^(discord|vesktop|org.telegram.desktop)$" }, opacity = "0.85 0.7" })
hl.window_rule({ match = { class = "^(Spotify)$" }, opacity = "0.8 0.6" })
hl.window_rule({ match = { class = "^(zen)$" }, opacity = "0.9 0.7" })

-- NOCTALIA LAYER RULES
hl.layer_rule({ match = { namespace = "noctalia" }, blur = true, ignore_alpha = 0.5 })
hl.layer_rule({ match = { namespace = "logout_dialog" }, blur = true })

-- FLOAT
hl.window_rule({ match = { tag = "settings" }, float = true })
hl.window_rule({ match = { tag = "viewer" }, float = true })
hl.window_rule({ match = { tag = "multimedia_video" }, float = true, size = "900 506" })
hl.window_rule({ match = { class = "^(org.pulseaudio.pavucontrol)$" }, float = true, size = "50% 60%" })

-- MISC
hl.window_rule({ match = { class = ".*" }, suppress_event = "maximize" })

-- XWAYLAND DRAG FIX
hl.window_rule({
  match = { class = "^$", title = "^$", xwayland = true, float = true, fullscreen = false, pin = false },
  no_initial_focus = true,
})

-- POPUPS AND DIALOGUES
hl.window_rule({
  match = { title = "^(Save As|Save a File|Pick Files)$" },
  float = true,
  size = "50% 60%",
  center = true,
})
hl.window_rule({ match = { initial_title = "Open Files" }, float = true, size = "70% 60%" })
