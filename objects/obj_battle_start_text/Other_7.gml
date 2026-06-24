if sprite_index == spr_border_anim_normal_2 {
	instance_create_layer(248, 280, "Instances", obj_battle_menu)
	instance_create_layer(-40, 440, "Instances_1", obj_heart_b)
	obj_dialogue.text_sentence_i = 0
	instance_destroy()
	instance_destroy(obj_fade_screen)
}