require("git"):setup {
	-- Order of status signs showing in the linemode
	order = 1500,
}

require("relative-motions"):setup(
	{ show_numbers="relative_absolute", show_motion = true, enter_mode ="cache_or_first" }
)

