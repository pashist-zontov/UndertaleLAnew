depth = 10
offset = -263
chars_in_line = 33

head = obj_dialogue.head

audio_play_sound(snd_generic_2_longer,1,1)

if head {
	chars_in_line = 25
	offset = -130
}

sentences = obj_dialogue.curr_dialogue
index = 1
sentence = ""
if obj_dialogue.text_sentence_i <= (array_length(sentences) - 1) {
	sentence = sentences[obj_dialogue.text_sentence_i]

	var _i = 0
	while _i < string_length(sentence)  {
		_i += chars_in_line
		if (_i >= string_length(sentence)) { break } // Больше нечего собирать

		var _search = _i
		while (_search > 0) and (string_char_at(sentence, _search) != " ") {
			_search -= 1
		}

		if (_search > 0) {
			// заменяем пробел переносом строки — длина строки не меняется
			sentence = string_delete(sentence, _search, 1)
			sentence = string_insert("\n ", sentence, _search)
			_i = _search
		}
		// если пробела не нашлось (одно длинное слово) — переносим жёстко, без замены
		else {
			sentence = string_insert("\n ", sentence, _i)
			_i += 1
		}
	}
}

switch head {
	case HEADS.ALEXIS_1:
		instance_create_layer(x-70, y+50, "interface", obj_draw_head)
		obj_draw_head.sprite_index = spr_talking_head_s
		break
	
	case HEADS.AURORA:
		instance_create_layer(x-70, y+50, "interface", obj_draw_head)
		obj_draw_head.sprite_index = spr_talking_head_a
		break
	case HEADS.ALEXIS_2:
		instance_create_layer(x-70, y+40, "interface", obj_draw_head)
		obj_draw_head.sprite_index = spr_talking_head_s2
		break
	case HEADS.TORIEL:
		instance_create_layer(x-70, y+50, "interface", obj_draw_head)
		obj_draw_head.sprite_index = spr_talking_head_t
		break
}

alarm[0] = game_get_speed*0.001

draw_set_font(fnt_dtm_mono)
draw_set_color(make_color_rgb(255, 255, 255))

