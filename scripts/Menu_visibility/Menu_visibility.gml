function menu_show() {
	var _tgt_y = obj_player.y
	var _tgt_x = obj_player.x

	static_pos_x = 320
	static_pos_y = 240

	if _tgt_x + static_pos_x > room_width {
		_tgt_x = room_width-static_pos_x
	}
	else if _tgt_x + -static_pos_x < 0 {
		_tgt_x = static_pos_x
	}
	if _tgt_y + static_pos_y > room_height {
		_tgt_y = room_height-static_pos_y
	}
	else if _tgt_y - static_pos_y < 0 {
		_tgt_y = static_pos_y
	}

	instance_create_layer(_tgt_x-256, _tgt_y-225, "interface", obj_menu_box_1)
	instance_create_layer(_tgt_x-224, _tgt_y-182, "interface", obj_draw_stats_1)
	
	with obj_heart_world {
		x = _tgt_x-224
		y = _tgt_y-77
		depth = 5
		block_selection = false
		visible = true
	}
	ht_base_x = obj_heart_world.x
	ht_base_y = obj_heart_world.y
	obj_player.block_movement = true
}

function menu_destroy() {
	with obj_heart_world {
		x = 0
		y = 0
		block_selection = true
		pos = -1
		visible = false
	}
	obj_player.block_movement = false

	instance_destroy(obj_menu_box_1)
	if instance_exists(obj_menu_box_2) { instance_destroy(obj_menu_box_2) }
	menu_idx = 0
}