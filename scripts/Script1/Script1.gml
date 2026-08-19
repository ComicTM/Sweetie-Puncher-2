function Moment_1(){
instance_destroy(Punched_Sweetie_Belle_LeftFacing_obj)
instance_destroy(Punched_Sweetie_Belle_RightFacing_obj)
instance_destroy(Victim_obj)
instance_destroy(AppleJack_Hoof_LeftFacing_Obj)
instance_destroy(AppleJack_Hoof_RightFacing_Obj)
}

function Moment_Sound(){
	audio_sound_pitch(Punch_snd, random_range(0.5, 1.5))
	audio_play_sound(Punch_snd, false, false)
	show_debug_message(player_obj.HP)
}