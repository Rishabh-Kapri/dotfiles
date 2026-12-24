-- Desktop: one 4K monitor
hl.monitor({ output = "DP-1", mode = "3840x2160@160", position = "0x0", scale = 1.25 })

hl.config({ xwayland = { force_zero_scaling = true } })
hl.env("QT_SCALE_FACTOR", "1.33")
