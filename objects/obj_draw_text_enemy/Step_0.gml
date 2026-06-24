if obj_dialogue.text_sentence_i > (array_length(sentences) - 1) {
	io_clear()
	if !enemy.attack_block {
		enemy.attack = true
		enemy.image_index = 32
	}
	if enemy.escaped {
		enemy.fade = 1
	}
	else if enemy.spare {
		obj_battle_map.sprite_index = spr_border_anim_reversed
		obj_battle_map.x -= 139
		if array_contains(obj_battle_menu.acts, obj_dialogue.actions[0]) {
			var _id = array_get_index(obj_battle_menu.acts, obj_dialogue.actions[0])
			array_delete(obj_battle_menu.acts, _id, 1)
		}
		if array_contains(obj_battle_menu.acts, obj_dialogue.actions[1]) {
			var _id = array_get_index(obj_battle_menu.acts, obj_dialogue.actions[1])
			array_delete(obj_battle_menu.acts, _id, 1)
		}
		if array_contains(obj_battle_menu.acts, obj_dialogue.actions[2]) {
			var _id = array_get_index(obj_battle_menu.acts, obj_dialogue.actions[2])
			array_delete(obj_battle_menu.acts, _id, 1)
		}
		
		
		var _b_heart = instance_find(obj_heart_b, 0)
		_b_heart.x = -40
		_b_heart.y = 440
	}
	audio_stop_sound(snd_generic_2_longer)
	obj_dialogue.text_sentence_i = 0
	instance_destroy()
}

if (keyboard_check_pressed(ord("X")) or keyboard_check_pressed(vk_shift)) {
	index = string_length(sentence)
}

if (keyboard_check_pressed(ord("Z")) or keyboard_check_pressed(vk_enter)) and !end_flag and (index >= string_length(sentence)) {
	end_flag = 1
}