
var _path_len = sprite_get_width(spr_border_r)/2 + windows_offtop/2
if unfolded and start_x < x + _path_len {
	
	if !instance_exists(obj_battle_map) { 
		r_window.visible = true
	}
	
	var _sigma = (start_x-x-_path_len/2)/20
	var _additor = _path_len*exp(_sigma)/power(1+exp(_sigma),2)
	x-= _additor*2
	battle_bar.x-= _additor*2
	r_window.image_xscale = 1/(1+exp((x-start_x)/36))
	r_window.image_alpha = 2/(1+exp((x-start_x)/56))-1
	/*show_debug_message(r_window.image_alpha)*/
}

if unfolded and start_x >= x + _path_len {
	x = start_x - _path_len
	battle_bar.x = x + 10
	r_window.image_xscale = 1
	r_window.image_alpha = 1
	r_window.x = x + sprite_width + windows_offtop
}

if !unfolded and start_x > x {
	var _sigma = (start_x-x-_path_len/2)/20
	var _additor = _path_len*exp(_sigma)/power(1+exp(_sigma),2)
	x+=_additor*2
	battle_bar.x+=_additor*2
	r_window.image_xscale = 1/(1+exp((x-start_x)/36))
	r_window.image_alpha = 2/(1+exp((x-start_x)/56))-1
}

if !unfolded and start_x <= x {
	x = start_x
	battle_bar.x = x + 10
	r_window.visible = false
}

if global.hp <= 0 {
	room_goto(rm_death)
	instance_create_layer(obj_heart_b.x, obj_heart_b.y, "Instances_1", obj_heart_death)
}