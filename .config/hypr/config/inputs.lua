-- Input configuration

hl.config({
	input = {
		accel_profile = "flat",
		kb_layout = "fi",
		-- kb_options = "lv3:lalt_switch",
		follow_mouse = 1,
		sensitivity = 0,
		repeat_delay = 300,
		repeat_rate = 40,
	},
	-- Uncomment the section below to enable software cursors; this can help with cursor display or behavior issues
	-- cursor = {
	--     no_hardware_cursors = 1,
	-- },
})

hl.gesture({ fingers = 4, direction = "horizontal", action = "workspace" })
hl.gesture({ fingers = 3, direction = "down", action = "close" })
hl.gesture({ fingers = 3, direction = "up", action = "fullscreen" })
hl.gesture({ fingers = 3, direction = "left", action = "float" })

-- touchpad conf
hl.device({
	name = "syna30d8:00-06cb:cea3-touchpad",
	natural_scroll = true,
	disable_while_typing = true,
})
