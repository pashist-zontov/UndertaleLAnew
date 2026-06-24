obj_fade_screen.fade = false
obj_fade_screen.alarm[0] = game_get_speed*0.04
obj_fade_screen.alarm[1] = game_get_speed*0.002
obj_player.cycle_sprites = obj_player.cycle_sprites_g
obj_player.idle_sprites = obj_player.idle_sprites_g
global.def = 3
global.armor = "Toriel Glasses"

audio_stop_all()
audio_play_sound(snd_confined_to_these_walls, 2, 1)
audio_sound_gain(snd_confined_to_these_walls, 0.55, 1)

room_goto(tgt_rm)
obj_player.x = tgt_x
obj_player.y = tgt_y
obj_fade_screen.x = tgt_x
obj_fade_screen.y = tgt_y
obj_player.block_movement = false

