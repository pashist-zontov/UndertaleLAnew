if fade == true and fade_v < 1 {
	fade_v += adding
	image_alpha = fade_v
}
if fade == true and fade_v >= 1 {
	fade_v = 1
	image_alpha = fade_v
}
if fade == false and fade_v > 0 {
	fade_v -= adding
	image_alpha = fade_v
}
if fade == false and fade_v <= 0 {
	fade_v = 0
	image_alpha = fade_v
}