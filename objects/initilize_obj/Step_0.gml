if file_exists("save.ini") {
	ini_open("save.ini")
	if ini_read_real("Save", "EndGame", 0) = 1 {
		ini_close()
		room_goto(post_endgame)
	}
}

if persistant_obj.game_started = 1 and mouse_check_button_pressed(mb_left){
	if !file_exists("save.ini") {
		room_goto(Room1)
	} else {
		room_goto(DeathScreen)
	}
}