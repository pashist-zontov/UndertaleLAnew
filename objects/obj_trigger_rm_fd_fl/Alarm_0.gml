obj_fade_screen.fade = false
audio_stop_all()
obj_fade_screen.alarm[0] = game_get_speed*0.02
obj_fade_screen.alarm[1] = game_get_speed*0.002

room_goto(tgt_rm)
obj_player.x = tgt_x
obj_player.y = tgt_y
obj_fade_screen.x = tgt_x
obj_fade_screen.y = tgt_y
obj_player.block_movement = false

