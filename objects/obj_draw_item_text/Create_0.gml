index = 1

sentence = obj_battle_menu.inventory_items[obj_heart_b.y_pos].text

if obj_battle_menu.inventory_items[obj_heart_b.y_pos].custom_newline == false { //non-custom newlines
	var _i = 0
	
	while _i < string_length(sentence)  {
		_i += 28
		while string_char_at(sentence, _i) != " " and _i < string_length(sentence) {
			_i--
		}
		
		sentence = string_insert("\n  ", sentence, _i)
	}
}

line_end = false

alarm[0] = game_get_speed*0.001

draw_set_font(fnt_hud)
draw_set_color(make_color_rgb(255, 255, 255))