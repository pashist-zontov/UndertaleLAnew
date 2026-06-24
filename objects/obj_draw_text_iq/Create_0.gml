index = 1

player = instance_find(obj_heart_b, 0)

audio_play_sound(snd_generic_1_longer,1,1)

sentence = "Aurora casted IQ shield."

var _i = 0
	
while _i < string_length(sentence)  {
	_i += 28
	while string_char_at(sentence, _i) != " " and _i < string_length(sentence) {
		_i--
	}
		
	sentence = string_insert("\n  ", sentence, _i)
}

line_end = false

alarm[0] = game_get_speed*0.001