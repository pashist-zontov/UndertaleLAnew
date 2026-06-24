if video_get_status() == video_status_closed and !block_selection {
	block_selection = true
	audio_play_sound(snd_cymbal,1,0)
	instance_create_layer(x+320, y+240, "instances", obj_fade_screen_white)
	obj_fade_screen_white.fade = true
	obj_fade_screen_white.adding = 0.006
	alarm[2] = game_get_speed*0.14
	
}

else if !block_selection {
	block_selection = true
	instance_create_layer(x+320, y+240, "instances", obj_fade_screen)
	obj_fade_screen.fade = true
	obj_fade_screen.adding = 0.05
	alarm[0] = game_get_speed*0.02
	alarm[1] = game_get_speed*0.03
}