if (index < string_length(sentence)) {
	index += 1
}
else {
	audio_stop_sound(snd_generic_1_longer)
}
alarm[0] = game_get_speed*0.001
