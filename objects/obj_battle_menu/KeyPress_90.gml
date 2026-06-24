if unfolded and !block_rotation and unselected {
	audio_play_sound(snd_confirm, 1, 0)
	unselected = false
	alarm[0] = game_get_speed*0.001
}

else if !block_rotation and unselected {
	audio_play_sound(snd_confirm, 1, 0)
	unfolded = true
	unselected = false
	alarm[0] = game_get_speed*0.005
}