obj_fade_screen.fade = false
obj_fade_screen.alarm[0] = game_get_speed*0.02

audio_play_sound(snd_stage_clear, 1, 1, 1, 0, 0.9)
room_goto(rm_credit_roll)
instance_destroy()