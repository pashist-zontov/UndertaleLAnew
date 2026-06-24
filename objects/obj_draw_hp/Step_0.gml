if reverse = 0 and image_alpha < 1 {
	image_alpha += 0.1
}
if reverse = 1 {
	image_alpha -= 0.1
}
if image_alpha < 0 {
	instance_destroy()
}