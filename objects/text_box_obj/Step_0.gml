if mouse_check_button_pressed(mb_left) {
	Switch_text = Switch_text + 1
	if global.HighScore >= 10000 {
		global.EndGame = 1
	}
}

if global.EndGame = 1 {
	if mouse_check_button_pressed(mb_left) {
		switch (Switch_text) {
			case 1: {
				audio_stop_sound(twilight_talk1_snd)
				audio_stop_sound(twilight_talk2_snd)
				audio_play_sound(twilight_talk2_snd, false, false)
				full_text = "Wait a Minute"
				displayed_text = ""
				char_index = 0
				break
			}
			case 2: {
				audio_stop_sound(twilight_talk1_snd)
				audio_stop_sound(twilight_talk2_snd)
				audio_play_sound(twilight_talk1_snd, false, false)
				full_text = "I think I can \ntake us back before \nRainbow Dash passed."
				displayed_text = ""
				char_index = 0
				break
			}
			case 3: {
				audio_stop_sound(twilight_talk1_snd)
				audio_stop_sound(twilight_talk2_snd)
				audio_play_sound(twilight_talk1_snd, false, false)
				full_text = "well no holding back \nfor saving a friend. \nYou Ready?"
				displayed_text = ""
				char_index = 0
				break
			}
			case 4: {
				audio_stop_sound(twilight_talk1_snd)
				audio_stop_sound(twilight_talk2_snd)
				audio_play_sound(Laser_Death_snd, false, false)
				instance_create_layer(0, 0, "Instances_2", Twilight_Spell_obj)
			}
		}
	}
}

if !file_exists("save.ini") and global.EndGame = 0 { 
	if mouse_check_button_pressed(mb_left) {
		switch (Switch_text) {
			case 1: {
				audio_stop_sound(twilight_talk1_snd)
				audio_stop_sound(twilight_talk2_snd)
				audio_play_sound(twilight_talk2_snd, false, false)
				full_text = "and that wound you up \nin jail"
				displayed_text = ""
				char_index = 0
				break
			}
			case 2: {
				audio_stop_sound(twilight_talk1_snd)
				audio_stop_sound(twilight_talk2_snd)
				audio_play_sound(twilight_talk1_snd, false, false)
				full_text = "you say, this is all for \nyour friend Rainbow \nDash?"
				displayed_text = ""
				char_index = 0
				break
			}
			case 3: {
				audio_stop_sound(twilight_talk1_snd)
				audio_stop_sound(twilight_talk2_snd)
				audio_play_sound(twilight_talk2_snd, false, false)
				full_text = "How did she die again? \nOver a video game?"
				displayed_text = ""
				char_index = 0
				break
			}
			case 4: {
				audio_stop_sound(twilight_talk1_snd)
				audio_stop_sound(twilight_talk2_snd)
				audio_play_sound(twilight_talk1_snd, false, false)
				full_text = "well lucky for you \nApple Jack i've been \nworking on a spell to \nhelp make things right."
				displayed_text = ""
				char_index = 0
				break
			}
			case 5: {
				audio_stop_sound(twilight_talk1_snd)
				audio_stop_sound(twilight_talk2_snd)
				audio_play_sound(twilight_talk2_snd, false, false)
				full_text = "a spell to reverse time, \nwith a small couple \nbonuses"
				displayed_text = ""
				char_index = 0
				break
			}
			case 6: {
				audio_stop_sound(twilight_talk1_snd)
				audio_stop_sound(twilight_talk2_snd)
				audio_play_sound(twilight_talk2_snd, false, false)
				full_text = "I'll of course follow \nyou and observe these \nchanges"
				displayed_text = ""
				char_index = 0
				break
			}
			case 7: {
				audio_stop_sound(twilight_talk1_snd)
				audio_stop_sound(twilight_talk2_snd)
				audio_play_sound(twilight_talk1_snd, false, false)
				full_text = "but these bonuses \nonly come if you \nwork hard enough \nfor them"
				displayed_text = ""
				char_index = 0
				break
			}
			case 8: {
				audio_stop_sound(twilight_talk1_snd)
				audio_stop_sound(twilight_talk2_snd)
				audio_play_sound(twilight_talk2_snd, false, false)
				full_text = "so what do you say? \nwanna travel back in \ntime?"
				displayed_text = ""
				char_index = 0
				break
			}
			case 9: {
				audio_stop_sound(twilight_talk1_snd)
				audio_stop_sound(twilight_talk2_snd)
				audio_play_sound(twilight_talk1_snd, false, false)
				full_text = ($"good. \nI have enough to give \nyou {global.Time_Travel_Points} bonuses")
				displayed_text = ""
				char_index = 0
				break
			}
			case 10: {
				audio_stop_sound(twilight_talk1_snd)
				audio_stop_sound(twilight_talk2_snd)
				audio_play_sound(twilight_talk2_snd, false, false)
				full_text = ("You Ready?")
				displayed_text = ""
				char_index = 0
				break
			}
			case 11: {
				audio_stop_sound(twilight_talk1_snd)
				audio_stop_sound(twilight_talk2_snd)
				audio_play_sound(Laser_Death_snd, false, false)
				instance_create_layer(0, 0, "Instances_2", Twilight_Spell_obj)
				if !file_exists("save.ini") {
					ini_open("save.ini")
					ini_write_real("Save", "HighScore", global.HighScore);
					ini_write_real("Save", "TimeTravelPoints", global.Time_Travel_Points);
					ini_write_real("Save", "SpentTimeTravelPoints", global.Spent_Time_Travel_Points);
					ini_write_real("Save", "ScoreMultAddition", global.ScoreMultAddition);
					ini_write_real("Save", "PunchSpeedScale", global.PunchSpeedScale);
					ini_write_real("Save", "StunTime", global.StunTime);
					ini_write_real("Save", "BaseScore", global.BaseScore);
					ini_write_real("Save", "MaxHP", global.MaxHP);
					ini_write_real("Save", "Regen", global.Regen);
					ini_write_real("Save", "EndGame", global.EndGame)
					ini_close()
				}
				break
			}
		}
	}
} if file_exists("save.ini") and global.EndGame = 0 {
	if mouse_check_button_pressed(mb_left) {
		switch (Switch_text) {
			case 1: {
				audio_stop_sound(twilight_talk1_snd)
				audio_stop_sound(twilight_talk2_snd)
				audio_play_sound(Laser_Death_snd, false, false)
				instance_create_layer(0, 0, "Instances_2", Twilight_Spell_obj)
				break
			}
		}
	}
}
	

if (char_index < string_length(full_text)) {
    text_timer--;
    if (text_timer <= 0) {
        // Add the next character to the displayed text
        displayed_text += string_char_at(full_text, char_index + 1); 
        char_index++;
        text_timer = text_speed; // Reset the timer
    }
}