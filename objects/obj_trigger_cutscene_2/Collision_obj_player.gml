if !obj_player.block_movement {
	
	obj_dialogue.update_flag = 1
	instance_create_layer(x, y, "interface", obj_lower_volume)
	flag_move = true
	obj_player.block_movement = true
}