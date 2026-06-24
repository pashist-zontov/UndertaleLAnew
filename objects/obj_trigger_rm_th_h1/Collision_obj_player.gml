if !obj_player.block_movement {

	obj_player.block_movement = true
	instance_create_layer(obj_player.x, obj_player.y, "interface", obj_fade_screen)
	obj_fade_screen.fade = true

	obj_player.sprite_index = obj_player.idle_sprites[obj_player.f_f]

	alarm[0] = game_get_speed*0.02
}