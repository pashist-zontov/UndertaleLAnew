var _tgt_y = obj_player.y
var _tgt_x = obj_player.x
var _offset = -231

if flag_move and obj_player.y < 661 {
	obj_player.sprite_index = spr_cycle_d_g
	obj_player.y += 4
}

else if flag_move and obj_player.y > 661 {
	obj_player.sprite_index = spr_cycle_u
	obj_player.y -= 4
}

if flag_move and obj_player.y = 661 and obj_player.x < 1121 {
	obj_player.sprite_index = spr_cycle_r_g
	obj_player.x += 4
}

else if flag_move and obj_player.y = 661 and obj_player.x > 1121 {
	obj_player.sprite_index = spr_cycle_l_g
	obj_player.x -= 4
}

if obj_player.y = 661 and obj_player.x = 1121 and flag_move {
	flag_move = 0
	obj_player.sprite_index = spr_u
	alarm[0] = game_get_speed*0.02
}

if flag_dialogue = 1 and !flag_block {
	flag_block = 1
	obj_main_villain_world.sprite_index = spr_mvw_turn_back
}

if flag_dialogue = 2 and !flag_block {
	flag_block = 1
	obj_dialogue.curr_dialogue = obj_dialogue.dialogue_db.sm_2
	obj_dialogue.head = HEADS.ALEXIS_1
	if obj_dialogue.head {
		_offset = -130
	}
	obj_dialogue.text_sentence_i = 0
	instance_create_layer(_tgt_x+_offset, _tgt_y+94, "interface", obj_draw_dialogue_cutscene_2)
	instance_create_layer(_tgt_x-288, _tgt_y+64, "interface", obj_text_box)
}

if flag_dialogue = 3 and !flag_block {
	flag_block = 1
	obj_main_villain_world.sprite_index = spr_mvw_hood_off
}

if flag_dialogue = 4 and !flag_block {
	audio_play_sound(snd_decaying_deceipt, 1, 1)
	flag_block = 1
	obj_dialogue.curr_dialogue = obj_dialogue.dialogue_db.choice_1
	obj_dialogue.head = HEADS.ALEXIS_2
	if obj_dialogue.head {
		_offset = -130
	}
	obj_dialogue.text_sentence_i = 0
	instance_create_layer(_tgt_x+_offset, _tgt_y+94, "interface", obj_draw_dialogue_cutscene_2)
	instance_create_layer(_tgt_x-288, _tgt_y+64, "interface", obj_text_box)
}

if flag_dialogue = 5 and !flag_block {
	flag_block = 1
	instance_create_layer(_tgt_x-224, _tgt_y+101, "interface", obj_heart_choise)
	instance_create_layer(_tgt_x-200, _tgt_y+94, "interface", obj_draw_choise)
	instance_create_layer(_tgt_x-288, _tgt_y+64, "interface", obj_text_box)
}

if flag_dialogue = 6 and !flag_block {
	flag_block = 1
	flag_dialogue = 7
	obj_dialogue.curr_dialogue = obj_dialogue.dialogue_db.choice_2
	obj_dialogue.head = HEADS.AURORA
	if obj_dialogue.head {
		_offset = -130
	}
	obj_dialogue.text_sentence_i = 0
	instance_create_layer(_tgt_x+_offset, _tgt_y+94, "interface", obj_draw_dialogue_cutscene_2)
	instance_create_layer(_tgt_x-288, _tgt_y+64, "interface", obj_text_box)
}

if flag_dialogue = 7 and !flag_block {
	flag_block = 1
	flag_dialogue = 8
	obj_dialogue.curr_dialogue = obj_dialogue.dialogue_db.sm_5
	obj_dialogue.head = HEADS.AURORA
	if obj_dialogue.head {
		_offset = -130
	}
	obj_dialogue.text_sentence_i = 0
	instance_create_layer(_tgt_x+_offset, _tgt_y+94, "interface", obj_draw_dialogue_cutscene_2)
	instance_create_layer(_tgt_x-288, _tgt_y+64, "interface", obj_text_box)
}

if flag_dialogue = 8 and !flag_block {
	flag_block = 1
	flag_dialogue = 9
	obj_dialogue.curr_dialogue = obj_dialogue.dialogue_db.sm_6
	obj_dialogue.head = HEADS.ALEXIS_2
	if obj_dialogue.head {
		_offset = -130
	}
	obj_dialogue.text_sentence_i = 0
	instance_create_layer(_tgt_x+_offset, _tgt_y+94, "interface", obj_draw_dialogue_cutscene_2)
	instance_create_layer(_tgt_x-288, _tgt_y+64, "interface", obj_text_box)
}

if flag_dialogue = 9 and !flag_block {
	flag_block = 1
	flag_dialogue = 9
	obj_dialogue.curr_dialogue = obj_dialogue.dialogue_db.sm_7
	obj_dialogue.head = HEADS.ALEXIS_2
	if obj_dialogue.head {
		_offset = -130
	}
	obj_dialogue.text_sentence_i = 0
	instance_create_layer(_tgt_x+_offset, _tgt_y+94, "interface", obj_draw_dialogue_cutscene_2)
	instance_create_layer(_tgt_x-288, _tgt_y+64, "interface", obj_text_box)
}

if flag_dialogue = 10 and !flag_block {
	flag_block = 1
	audio_stop_all()
	audio_play_sound(snd_b,1,0)
	alarm[8] = game_get_speed*0.02
}