if (keyboard_check_pressed(ord("X")) or keyboard_check_pressed(vk_shift)) {
	index = string_length(sentence)
}

if line_end and ((keyboard_check_pressed(ord("X")) or keyboard_check_pressed(vk_shift)) or (keyboard_check_pressed(ord("Z")) or keyboard_check_pressed(vk_enter))) {
	alarm[2] = game_get_speed*0.001
}