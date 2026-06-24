index = 1

audio_play_sound(snd_generic_1_longer,1,1)

enemy = instance_find(obj_enemy, 0)
player = instance_find(obj_heart_b, 0)
b_map = instance_find(obj_battle_map, 0)

sentence = obj_battle_menu.inventory_items[obj_heart_b.y_pos].text

if obj_battle_menu.inventory_items[obj_heart_b.y_pos].custom_newline == false { //non-custom newlines
	var _i = 0
	
	while _i < string_length(sentence)  {
		_i += 28
		while string_char_at(sentence, _i) != " " and _i < string_length(sentence) {
			_i--
		}
		sentence = string_insert(string_char_at(sentence, 0) = "*"? "\n   " : "\n", sentence, _i)
		sentence = string_delete(sentence, _i+1, 1)
	}
}

line_end = false

alarm[0] = game_get_speed*0.001

draw_set_font(fnt_hud)
draw_set_color(make_color_rgb(255, 255, 255))