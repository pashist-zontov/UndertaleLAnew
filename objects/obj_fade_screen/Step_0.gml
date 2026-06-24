if fade == true and fade_v < 1 {
	fade_v += adding
	obj_fade_screen.image_alpha = fade_v
}
if fade == true and fade_v >= 1 {
	fade_v = 1
	obj_fade_screen.image_alpha = fade_v
}
if fade == false and fade_v > 0 {
	fade_v -= adding
	obj_fade_screen.image_alpha = fade_v
}
if fade == false and fade_v <= 0 {
	fade_v = 0
	obj_fade_screen.image_alpha = fade_v
}
video_set_volume(1-fade_v)
audio_sound_gain(audio_id, 1-fade_v, 1)