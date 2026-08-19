function random_typewriter() {
	randomize()
	var chosen_typewriter = random_range(0,8)
	audio_play_sound(typewriter_sounds[chosen_typewriter], false, false, 2.0)
}

if char_index = string_length(full_text) {
	Switch_text = Switch_text + 1
	switch (Switch_text) {
		case 1: {
			image_xscale = 0.65
			full_text = "this isnt right     "
			displayed_text = ""
			char_index = 0
			break
		}
		case 2: {
			image_xscale = 0.65
			full_text = "run run run run run run run run run run"
			displayed_text = ""
			char_index = 0
			break
		}
		case 3: {
			image_xscale = 0.65
			full_text = "RUUUUUUUUUUUUUUUUUUUUUUUUUUUUUUUUUUUUUUUUUUUUUUUUUUUUUUUUUUUUUUUUUUUUUUUUUUUUUUUUUUUUUUUN"
			displayed_text = ""
			char_index = 0
			text_speed = 3
			break
		}
	}
}
if (char_index = floor(string_length(full_text)/2)) and Switch_text = 3 {
	instance_create_layer(0, 0, "Instances_1", jumpscare_obj)
	audio_play_sound(David_Spotting, false, false)
	audio_playing = 1
}

if !audio_is_playing(David_Spotting) and audio_playing = 1 {
	ini_open("save.ini")
	ini_write_real("Save", "EndGame", global.EndGame)
	ini_close()
	game_end()
}



if (char_index < string_length(full_text)) {
    text_timer--;
    if (text_timer <= 0) {
        // Add the next character to the displayed text
		random_typewriter()
        displayed_text += string_char_at(full_text, char_index + 1); 
        char_index++;
		image_xscale = image_xscale + 0.35
        text_timer = text_speed; // Reset the timer
    }
}