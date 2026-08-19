escape = keyboard_check_pressed(vk_escape)
fullscreen = keyboard_check_pressed(vk_f11)
Reset = keyboard_check_pressed(ord("R"))

if escape = 1 {
	game_end()
}

if fullscreen = 1 {
	if window_get_fullscreen() {
		window_set_fullscreen(false); // Switch to windowed mode
	} else {
		window_set_fullscreen(true); // Switch to fullscreen mode
	}
}
if Reset = 1 {
	if file_exists("save.ini") {
		file_delete("save.ini")
		game_end()
	}
}