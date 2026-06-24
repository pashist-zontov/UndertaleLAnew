if (index < string_length(sentence)) {
	index += 1
	alarm[0] = game_get_speed*0.001
}

else if obj_battle_menu.inventory_items[obj_heart_b.y_pos].hp != 0 {
	audio_stop_sound(snd_generic_1_longer)
	alarm[1] = game_get_speed*0.02
}

else if obj_battle_menu.inventory_items[obj_heart_b.y_pos].iq != 0 {
	audio_stop_sound(snd_generic_1_longer)
	alarm[3] = game_get_speed*0.02
}

else {
	line_end = true
	audio_stop_sound(snd_generic_1_longer)
}