if PunchKey = 0 and mouse_check_button_pressed(mb_left) {
	PunchKey = 1
}

if PunchKey = 3 {
	Skip_Timer--
	if mouse_check_button_pressed(mb_left) {
		instance_destroy(skip_obj)
		layer_sequence_speedscale(seq_id, 1)
		Skip_Timer = Skip_Speed
		PunchKey = 4
	}
}

if PunchKey = 2 and mouse_check_button_pressed(mb_left) {
	instance_create_layer(224, 224, "Instances_2", skip_obj)
	layer_sequence_speedscale(seq_id, 0)
	PunchKey = 3
}

if PunchKey = 1 and HoofPunched = 0 {
	seq_id = layer_sequence_create("Assets_1", 321, 180, Hit_Left_Box_seq)
	HoofPunched = 1
	PunchKey = 2
}
if PunchKey = 1 and HoofPunched = 1 {
	seq_id = layer_sequence_create("Assets_1", 321, 180, Hit_Right_Box_seq)
	HoofPunched = 0
	PunchKey = 2
}

if Skip_Timer <= 0 {
	room_goto(Room1)
}


if layer_sequence_is_finished(seq_id) {
	layer_sequence_destroy(seq_id)
	instance_create_layer(-68, 269, "Instances", AppleJack_Hoof_RightFacing_Obj)
	instance_create_layer(461, 269, "Instances", AppleJack_Hoof_LeftFacing_Obj)
	PunchKey = 0
}


if Punched = 0 {
	Roulette_Timer--
	if Roulette_Timer <= 0 {
		Roulette_Slot++
		if Roulette_Slot > 5 {
			Roulette_Slot = 0
		}
		Roulette_Timer = Roulette_Speed
	}
}
if Punched = 1 {
	switch (Roulette_Slot) {
		case 0: {
			global.ScoreMultAddition = global.ScoreMultAddition + 1
			show_debug_message(global.ScoreMultAddition)
			break
		}
		case 1: {
			global.PunchSpeedScale = global.PunchSpeedScale + 0.5
			show_debug_message(global.PunchSpeedScale)
			break
		}
		case 2: {
			global.StunTime = global.StunTime * 0.94
			show_debug_message(global.StunTime)
			break
		}
		case 3: {
			global.BaseScore = global.BaseScore + 1
			show_debug_message(global.BaseScore)
			break
		}
		case 4: {
			global.MaxHP = global.MaxHP + 1
			show_debug_message(global.MaxHP)
			break
		}
		case 5: {
			global.Regen = global.Regen + 0.5
			show_debug_message(global.Regen)
			break
		}
	}
	global.Time_Travel_Points = global.Time_Travel_Points - 1
	show_debug_message(global.Time_Travel_Points)
	global.Spent_Time_Travel_Points = global.Spent_Time_Travel_Points + 1
	show_debug_message(global.Spent_Time_Travel_Points)
	Punched = 2
}
if Punched = 3 {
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
		ini_close()
	}
	if global.Time_Travel_Points <= 0 {
		room_goto(Room1)
	}
	Punched = 0
}