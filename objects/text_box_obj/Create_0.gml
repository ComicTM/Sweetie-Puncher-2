// The full text to be displayed
full_text = ""

// The text currently displayed on screen
displayed_text = "";

// Index of the next character to add to displayed_text
char_index = 0;

// Speed at which characters appear (e.g., 5 steps per character)
text_speed = 3;

// Counter for the text speed
text_timer = text_speed;

Switch_text = 0

global.EndGame = 0

audio_stop_all()
audio_play_sound(Avril_14th, false, true)

if persistant_obj.game_started = 0 {
	show_debug_message(global.HighScore)
	if global.HighScore <= global.Score {
	global.HighScore = global.Score
	show_debug_message(global.HighScore)
	global.Time_Travel_Points = global.Time_Travel_Points + floor(global.HighScore/50)
	global.Time_Travel_Points = global.Time_Travel_Points - global.Spent_Time_Travel_Points
	show_debug_message("timetravel from level" + string(global.Time_Travel_Points))
	}
}
show_debug_message("highscore" + string(global.HighScore))
show_debug_message("timetravel after subtraction" + string(global.Time_Travel_Points))

if !file_exists("save.ini") { 
	switch (Switch_text) {
		case 0: {
			audio_play_sound(twilight_talk1_snd, false, false)
			full_text = "So you beat up a filly \nhuh"
			break
		}
	}
}

if file_exists("save.ini") {
	switch (Switch_text) {
		case 0: {
			audio_play_sound(twilight_talk1_snd, false, false)
			full_text = ($"Your Highscore is: \n{global.HighScore}. \nYou have {global.Time_Travel_Points} bonuse(s). \nYou Ready?")
			if file_exists("save.ini") {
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