

if total == 26 and !block_flag {
	block_flag = 1
	var _tgt_y = obj_player.y
	var _tgt_x = obj_player.x

	if obj_player.y+240 > room_height {
		_tgt_y = room_height-240
	}
	else if obj_player.y-240 < 0 {
		_tgt_y = 240
	}

	if obj_player.x+320 > room_width {
		_tgt_x = room_width-320
	}
	else if obj_player.x-320 < 0 {
		_tgt_x = 320
	}

	instance_create_layer(_tgt_x+420, _tgt_y-160, "interface", obj_achievement)
	obj_achievement.extend = 1
	alarm[0] = game_get_speed*0.08
	alarm[1] = game_get_speed*0.09
}