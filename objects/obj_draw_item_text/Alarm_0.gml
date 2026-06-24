if (index < string_length(sentence)) {
	index += 1
	alarm[0] = game_get_speed*0.001
}

else if obj_battle_menu.inventory_items[obj_heart_b.y_pos].hp != 0 {
	alarm[1] = game_get_speed*0.02
}

else {
	line_end = true
}