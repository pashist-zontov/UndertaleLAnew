obj_fade_screen.fade = false
obj_fade_screen.alarm[0] = game_get_speed*0.02

audio_play_sound(snd_synchronization, 1, 1, 1, 0, 1)
room_goto(rm_credit_roll)
instance_destroy()