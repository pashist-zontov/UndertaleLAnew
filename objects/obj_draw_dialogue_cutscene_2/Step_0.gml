if obj_dialogue.text_sentence_i > (array_length(sentences) - 1) {
	audio_stop_sound(snd_generic_2_longer)
	obj_trigger_cutscene_2.flag_dialogue++
	obj_trigger_cutscene_2.flag_block = 0
	io_clear()
	instance_destroy()
	if head {instance_destroy(obj_draw_head)}
	instance_destroy(obj_text_box)
	instance_destroy(obj_draw_head)
}

if (keyboard_check_pressed(ord("X")) or keyboard_check_pressed(vk_shift)) {
	index = string_length(sentence)
}
