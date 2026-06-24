index = 1

audio_play_sound(snd_generic_1_longer,1,1)

sentence = obj_dialogue.dialogue_2

var _i = 0
	
while _i < string_length(sentence)  {
	_i += 28
	while string_char_at(sentence, _i) != " " and _i < string_length(sentence) + 1 {
		_i--
	}
	sentence = string_insert(string_char_at(sentence, 0) = "*"? "\n   " : "\n", sentence, _i)
	sentence = string_delete(sentence, _i+1, 1)
}

alarm[0] = game_get_speed*0.001

draw_set_font(fnt_hud)
draw_set_color(make_color_rgb(255, 255, 255))