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

if (index < string_length(sentence)) {
	index += 1
	if head {obj_draw_head.image_speed = 1}
}
else if (keyboard_check_pressed(ord("Z")) or keyboard_check_pressed(vk_enter)) {
	instance_destroy()
	if head {instance_destroy(obj_draw_head)}
	obj_dialogue.text_sentence_i++
	instance_create_layer(_tgt_x+offset, _tgt_y+94, "interface", obj_draw_dialogue_cutscene_2)
}
else {
	audio_stop_sound(snd_generic_2_longer)
}
if (index >= string_length(sentence)) and head {
	obj_draw_head.image_speed = 0
	obj_draw_head.image_index = 0
}
alarm[0] = game_get_speed*0.001