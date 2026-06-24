if sprite_index == spr_mvw_turn_back {
	obj_trigger_cutscene_2.flag_dialogue++
	obj_trigger_cutscene_2.flag_block = 0
	sprite_index = spr_mvw_hood_front
}
if sprite_index == spr_mvw_hood_off {
	obj_trigger_cutscene_2.flag_dialogue++
	obj_trigger_cutscene_2.flag_block = 0
	sprite_index = spr_mvw_bare_front
}