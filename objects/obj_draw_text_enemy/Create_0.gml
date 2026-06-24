
depth = 10



text_speed = 0.001
enemy = instance_find(obj_enemy, 0)
end_flag = 0

if enemy.violent_mode {
	audio_play_sound(snd_generic_2_longer,1,1,1,0,0.75)
}
else {
	audio_play_sound(snd_generic_2_longer,1,1)
}

sentences = obj_dialogue.dialogue
index = 1

if obj_dialogue.text_sentence_i <= (array_length(sentences) - 1) {
	
	sentence = sentences[obj_dialogue.text_sentence_i]

	var _i = 0
	while _i < string_length(sentence)  {
		_i += 18
		while string_char_at(sentence, _i) != " " and _i < string_length(sentence) + 1 {
			_i--
		}

		sentence = string_insert(string_char_at(sentence, 0) = "*"? "\n   " : "\n", sentence, _i)
		sentence = string_delete(sentence, _i+1, 1)
	}
}

alarm[0] = game_get_speed*0.001


