if (index < string_length(sentence)) {
	index += 1
}
else if end_flag {

	instance_destroy()
	obj_dialogue.text_sentence_i++
	var _new_text = instance_create_layer(x, y, "Instances_1", obj_draw_text_enemy)
	_new_text.text_speed = text_speed
}
else {
	audio_stop_sound(snd_generic_2_longer)
}
alarm[0] = game_get_speed*text_speed