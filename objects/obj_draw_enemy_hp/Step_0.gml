if !instance_exists(obj_heart_b) {
	exit
}

if obj_heart_b.fade and image_alpha != 0 {
	image_alpha -= obj_heart_b.sub
}
else if image_alpha = 0 {
	instance_destroy()
}