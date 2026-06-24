audio_play_sound(snd_confirm,1,0)
if pos = 0 {
	obj_trigger_cutscene_2.flag_dialogue++
	obj_trigger_cutscene_2.flag_block = 0
	instance_destroy(obj_text_box)
	instance_destroy(obj_draw_choise)
	instance_destroy()
}
if pos = 1 {
	obj_trigger_cutscene_2.flag_dialogue += 2
	obj_trigger_cutscene_2.flag_block = 0
	instance_destroy(obj_text_box)
	instance_destroy(obj_draw_choise)
	instance_destroy()
}