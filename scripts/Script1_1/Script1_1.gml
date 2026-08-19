function Box_Moment1(){
instance_destroy(AppleJack_Hoof_LeftFacing_Obj)
instance_destroy(AppleJack_Hoof_RightFacing_Obj)
}

function Box_Moment2(){
	audio_sound_pitch(Punch_snd, random_range(0.5, 1.5))
	audio_play_sound(Punch_snd, false, false)
	upgradeplayer_obj.Punched = upgradeplayer_obj.Punched + 1
}