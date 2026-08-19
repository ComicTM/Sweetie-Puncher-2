audio_stop_all()
audio_play_sound(Boards_of_Canada___Music_Is_Math, false, true)


persistant_obj.game_started = 0
ScoreMult = global.BaseScore
PunchKey = 0
Hoof_Punched = 0
deathanimhappen = 0
seq_id1 = 0
seq_id2 = 0
seq_id3 = 0
global.Score = 0
randomize()
MaxHP = irandom_range(7, global.MaxHP)
HP = round(MaxHP/2)
EmotionChangeEdge = irandom_range(1, MaxHP-2)
EmotionChangeAngry = irandom_range(EmotionChangeEdge+1, MaxHP)
show_debug_message("MaxHP:" + string(MaxHP))
