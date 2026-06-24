/*if fade and image_alpha != 0 {
	image_alpha -= 0.02
}
else if image_alpha = 0 {
	instance_destroy()
}
*/
//show_debug_message(instance_exists(obj_fade_screen))
if !enemy.attack {
	invulnerable_frame = 20
	sprite_index = spr_heart
	exit
}
if invulnerable_frame < invulnerable_frames {
	invulnerable_frame++
	sprite_index = spr_heart_damaged
}
else if sprite_index == spr_heart_damaged  {
	sprite_index = spr_heart
}
var _map = instance_find(obj_battle_map, 0)
var _f_u = keyboard_check(vk_up) and y - spd >= _map.y + 8
var _f_d = keyboard_check(vk_down) and y + spd + sprite_height <= _map.y + _map.sprite_height - 8
var _f_l = keyboard_check(vk_left) and x - spd >= _map.x + 1
var _f_r = keyboard_check(vk_right) and x + spd + sprite_width <= _map.x + _map.sprite_width - 4

x += spd*(_f_r-_f_l)
y += spd*(_f_d-_f_u)
if invulnerable_frame < invulnerable_frames
	exit
var _shuriken = instance_nearest(x,y,obj_shuriken)
if instance_exists(_shuriken) {
	// if (x-_shuriken.x)^2+(y-_shuriken.y)^2 <= (sprite_width + _shuriken.sprite_width/2)^2 {
	if place_meeting(x, y, _shuriken) {
		audio_play_sound(snd_hurt1, 1, 0)
		invulnerable_frame = 0
		global.hp = max(global.hp-4+(4*resist/100), 0)
		//show_debug_message(global.hp)
	}
}