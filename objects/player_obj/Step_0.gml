function sequence_finished(seq_id, Sweetie_Belle, left = true) {
	if layer_sequence_is_finished(seq_id) {
		player_obj.HP--
		layer_sequence_destroy(seq_id)
		instance_create_layer(-68, 269,"Instances", AppleJack_Hoof_RightFacing_Obj)
		instance_create_layer(461, 269,"Instances", AppleJack_Hoof_LeftFacing_Obj)
		if left = true {
			instance_create_layer(192, 2,"Instances", Sweetie_Belle)
		}
		if left = false {
			instance_create_layer(126, 2,"Instances", Sweetie_Belle)
		}
		PunchKey = 0
	}
}

function sweetie_exists(Sweetie_Belle) {
	if instance_exists(Sweetie_Belle) {
		with Sweetie_Belle {
			image_speed = global.StunTime
			if image_index >= 1 {
				with player_obj {
					randomize()
					MaxHP = irandom_range(HP+3, global.MaxHP)
					show_debug_message(MaxHP)
					EmotionChangeEdge = irandom_range(1, MaxHP-2)
					EmotionChangeAngry = irandom_range(EmotionChangeEdge+1, MaxHP)
					instance_create_layer(145, 7,"Instances", Victim_obj)
					ScoreMult = global.BaseScore
					instance_destroy(Sweetie_Belle)
				}
			}
		}
	}
}

function Get_Punched(left) {
	if left = true {
		seq_id1 = layer_sequence_create("Assets_1", 321, 180, Hit_Left_seq)
		layer_sequence_speedscale(seq_id1, global.PunchSpeedScale)
	} if left = false {
		seq_id2 = layer_sequence_create("Assets_1", 321, 180, Hit_Right_seq)
		layer_sequence_speedscale(seq_id2, global.PunchSpeedScale)
	}
	global.Score = global.Score + ScoreMult
	ScoreMult = ScoreMult + global.ScoreMultAddition
	Hoof_Punched = Hoof_Punched + 1
	if Hoof_Punched > 1 {Hoof_Punched = 0}
	PunchKey = 2
}

with AppleJack_Hoof_LeftFacing_Obj {
	image_speed = global.Regen
	if (image_index >= image_number - 1) {
		if player_obj.deathanimhappen != 1 {
			image_index = 0
		}
	}
}


with AppleJack_Hoof_RightFacing_Obj {
	image_speed = global.Regen
	if (image_index >= image_number - 1) {
		if player_obj.deathanimhappen != 1 {
			image_index = 0
			player_obj.HP++
			instance_create_layer(273, 35, "Instances_2", sparkle_obj)
			audio_sound_pitch(Heal_snd, random_range(0.8, 1.2))
			audio_play_sound(Heal_snd, false, false)
			show_debug_message(player_obj.HP)
		}
	}
}

if HP < EmotionChangeEdge {
	with Victim_obj {
		sprite_index = Crying_Sweetie_Belle_spr
	}
} else if HP >= EmotionChangeEdge and HP < EmotionChangeAngry {
	with Victim_obj {
		Victim_obj.sprite_index = Edged_Sweetie_Belle_spr
	}
} else if HP >= EmotionChangeAngry {
	with Victim_obj {
		Victim_obj.sprite_index = Angry_Sweetie_Belle_spr
	}
}


if PunchKey = 0 and deathanimhappen != 1{
	PunchKey = mouse_check_button_pressed(mb_left)
}

if PunchKey = 2 and mouse_check_button_pressed(mb_left) {
	ScoreMult = global.BaseScore
}

if PunchKey = 1 and Hoof_Punched = 0 and deathanimhappen != 2 {
	Get_Punched(true)
}
if PunchKey = 1 and Hoof_Punched = 1 and deathanimhappen != 2 {
	Get_Punched(false)
}
if HP < 0 and deathanimhappen != 1{
	seq_id3 = layer_sequence_create("Assets_1", 324, 182, LossHPdeathanimation_seq)
	deathanimhappen = 1
}
if HP > MaxHP and deathanimhappen != 2{
	instance_create_layer(0, 0, "Instances_2", MaxHPDeathAnim_obj)
	audio_play_sound(Laser_Death_snd, false, false)
	deathanimhappen = 2
}
if deathanimhappen = 1 {
	instance_destroy(Victim_obj)
	instance_destroy(Punched_Sweetie_Belle_LeftFacing_obj)
	instance_destroy(Punched_Sweetie_Belle_RightFacing_obj)
}

sweetie_exists(Punched_Sweetie_Belle_LeftFacing_obj)
sweetie_exists(Punched_Sweetie_Belle_RightFacing_obj)

if layer_sequence_is_finished(seq_id1) or layer_sequence_is_finished(seq_id2) {
sequence_finished(seq_id1, Punched_Sweetie_Belle_LeftFacing_obj, true)
sequence_finished(seq_id2, Punched_Sweetie_Belle_RightFacing_obj, false)
}

if layer_sequence_is_finished(seq_id3) {
	room_goto(DeathScreen)
}