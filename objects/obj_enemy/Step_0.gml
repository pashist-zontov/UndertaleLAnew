if sprite_index == enemy_data.sprites.violent and abs(image_index-38)<0.2 {
	audio_play_sound(mus_sfx_eyeflash, 1, 0)
}

if fade and image_alpha > 0 {
	image_alpha -= 0.05
}
else if fade and !instance_exists(obj_fade_screen) {
	instance_create_layer(320, 240, "Instances_1", obj_fade_screen)
	obj_fade_screen.fade = true
	obj_fade_screen.adding = 0.025
	alarm[0] = game_get_speed*0.04
}