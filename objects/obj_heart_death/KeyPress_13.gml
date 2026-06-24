if sprite_index == spr_game_over_screen and !instance_exists(obj_fade_screen) {
	instance_create_layer(320, 240, "Instances_1", obj_fade_screen)
	obj_fade_screen.fade = true
	obj_fade_screen.audio_id = snd_courage
	alarm[0] = game_get_speed*0.02
}