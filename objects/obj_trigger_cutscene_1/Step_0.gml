if flag_move and obj_player.x < 421 {
	obj_player.sprite_index = spr_cycle_r
	obj_player.x += 4
}

else if flag_move and obj_player.x > 421 {
	obj_player.sprite_index = spr_cycle_l
	obj_player.x -= 4
}

if flag_move and obj_player.x = 421 and obj_player.y < 861 {
	obj_player.sprite_index = spr_cycle_d
	obj_player.y += 4
}

else if flag_move and obj_player.x = 421 and obj_player.y > 861 {
	obj_player.sprite_index = spr_cycle_u
	obj_player.y -= 4
}

if obj_player.y = 861 and obj_player.x = 421 and flag_move {
	flag_move = 0
	obj_player.sprite_index = spr_u
	alarm[0] = game_get_speed*0.01
}

if flag_dialogue = 1 and !flag_block {
	flag_block = 1
	obj_player.block_movement = true
	instance_create_layer(obj_player.x, obj_player.y, "interface", obj_fade_screen)
	obj_fade_screen.audio_id = snd_fallen_angel
	obj_fade_screen.fade = true
	obj_fade_screen.adding = 0.05

	alarm[1] = game_get_speed*0.05
}
