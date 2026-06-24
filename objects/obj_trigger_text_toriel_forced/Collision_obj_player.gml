var _tgt_y = obj_player.y
var _tgt_x = obj_player.x
var _offset = -231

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

if !obj_player.block_movement {

	obj_dialogue.curr_dialogue = obj_dialogue.dialogue_db.to_th_1
	obj_dialogue.head = HEADS.TORIEL
	if obj_dialogue.head {
		_offset = -130
	}
	obj_dialogue.text_sentence_i = 0
	obj_player.block_movement = true
	obj_player.sprite_index = spr_u
	instance_create_layer(obj_player.x+_offset, _tgt_y+94, "interface", obj_draw_dialogue)
	instance_create_layer(obj_player.x-288, _tgt_y+64, "interface", obj_text_box)
	x = -9999
	y = 9999
}