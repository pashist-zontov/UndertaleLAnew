draw_self()
if resist != 0 {
	var _size = 0.5
	if instance_exists(obj_battle_map) {
		_size = obj_battle_map.phase > 1 ? 1 : 0.5
	}
	draw_sprite_ext(spr_shield, 0, x+sprite_width/2-44*_size/2, y+sprite_height/2-32*_size/2, _size, _size, 0, c_white, 1)
	shader_reset()
}
