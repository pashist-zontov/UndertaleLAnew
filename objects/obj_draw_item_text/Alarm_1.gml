if sentence != "* " + string(obj_battle_menu.inventory_items[obj_heart_b.y_pos].hp) + " HP restored." {
	sentence = "* " + string(obj_battle_menu.inventory_items[obj_heart_b.y_pos].hp) + " HP restored."
	index = 1
}

if (index < string_length(sentence)) {
	index += 1
	alarm[1] = game_get_speed*0.001
}

else {
	line_end = true
}