hl.config({
  input = {
    kb_layout = "us",
    kb_variant = "",
    kb_model = "",
    kb_options = "",
    kb_rules = "",
    follow_mouse = 1,
    sensitivity = 0.65, -- -1.0 - 1.0, 0 means no modification.
    accel_profile = "flat",

    -- Key repeat
    repeat_rate = 28,   -- default is 25
    repeat_delay = 300, -- default is 600

    touchpad = {
      natural_scroll = true,
    },
  },
})
hl.gesture({ fingers = 3, direction = "horizontal", action = "workspace" })
