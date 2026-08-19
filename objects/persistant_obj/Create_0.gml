if !file_exists("save.ini") {
	global.HighScore = 0
	global.Time_Travel_Points = 0
	global.Spent_Time_Travel_Points = 0
	global.ScoreMultAddition = 1
	global.PunchSpeedScale = 10
	global.StunTime = 18
	global.BaseScore = 1
	global.MaxHP = 15
	global.Regen = 3
}
if file_exists("save.ini") {
	ini_open("save.ini")
	global.HighScore = ini_read_real("Save", "HighScore", 0)
	global.Time_Travel_Points = ini_read_real("Save", "TimeTravelPoints", 0)
	global.Spent_Time_Travel_Points = ini_read_real("Save", "SpentTimeTravelPoints", 0)
	global.ScoreMultAddition = ini_read_real("Save", "ScoreMultAddition", 0)
	global.PunchSpeedScale = ini_read_real("Save", "PunchSpeedScale", 0)
	global.StunTime = ini_read_real("Save", "StunTime", 0)
	global.BaseScore = ini_read_real("Save", "BaseScore", 0)
	global.MaxHP = ini_read_real("Save", "MaxHP", 0)
	global.Regen = ini_read_real("Save", "Regen", 0)
	global.EndGame = ini_read_real("Save", "EndGame", 0)
	ini_close()
	show_debug_message("HighScore: " + string(global.HighScore))
	show_debug_message("Time Travel Points: " + string(global.Time_Travel_Points))
	show_debug_message("Spent Time Travel Points: " + string(global.Spent_Time_Travel_Points))
	show_debug_message("Score Mult Addition: " + string(global.ScoreMultAddition))
	show_debug_message("Punch Speed Scale: " + string(global.PunchSpeedScale))
	show_debug_message("Stun Time: " + string(global.StunTime))
	show_debug_message("Base Score: " + string(global.BaseScore))
	show_debug_message("Max HP: " + string(global.MaxHP))
	show_debug_message("Regen: " + string(global.Regen))
}


game_started = 1