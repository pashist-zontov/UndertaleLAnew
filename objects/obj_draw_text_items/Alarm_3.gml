
if sentence != "* " + string(obj_battle_menu.inventory_items[obj_heart_b.y_pos].iq) + " IQ restored." {
	sentence = "* " + string(obj_battle_menu.inventory_items[obj_heart_b.y_pos].iq) + " IQ restored."
	global.iq = max(min(global.iq+obj_battle_menu.inventory_items[obj_heart_b.y_pos].iq,global.iq_cap), 0)
	index = 1
	audio_play_sound(snd_speedup,1,0)
}

if (index < string_length(sentence)) {
	index += 1
	alarm[3] = game_get_speed*0.001
}

else {
	line_end = true
}