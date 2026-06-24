//show_debug_message(instance_exists(obj_fade_screen))
if sprite_index == spr_soul_breaking and abs(image_index-12)<0.4 {
	audio_play_sound(snd_break1, 1, 0)
}
if sprite_index == spr_soul_breaking and abs(image_index-36)<0.4 {
	audio_play_sound(snd_break2, 1, 0)
}


if image_alpha < 1 {
	image_alpha += 0.05
}
