depth = 10
offset = -263
chars_in_line = 33

audio_play_sound(snd_generic_2_longer,1,1)

head = obj_dialogue.head

if head {
	chars_in_line = 25
	offset = -130
}

sentences = obj_dialogue.curr_dialogue
index = 1

if obj_dialogue.text_sentence_i <= (array_length(sentences) - 1) {
	
	sentence = sentences[obj_dialogue.text_sentence_i]

	var _i = 0
	while _i < string_length(sentence)  {
		_i += chars_in_line
		while string_char_at(sentence, _i) != " " and _i < string_length(sentence) {
			_i--
		}
	
		sentence = string_insert("\n ", sentence, _i)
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

