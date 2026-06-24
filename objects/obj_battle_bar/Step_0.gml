if mode_rot != 0 {
	image_speed = abs(mode_rot*mode_rot*mode_rot)*2
	var _to_right = mode_rot > 0
	if image_speed >= 100 {
		mode_cur += 2 * _to_right - 1
		mode_rot -= 2 * _to_right - 1
		mode_cur = (mode_cur + array_length(idle_sprites)) % array_length(idle_sprites)
		sprite_index = idle_sprites[mode_cur]
		return
	}
	if sprite_get_number(sprite_index) > 1{
		if array_contains(change_sprites[_to_right], sprite_index){
			return
		}
		sprite_index = change_sprites[_to_right][mode_cur]
		image_index = sprite_get_number(sprite_index) - image_index
	}
	else{
		sprite_index = change_sprites[_to_right][mode_cur]
	}
	mode_cur += 2 * _to_right - 1
	mode_rot -= 2 * _to_right - 1
	mode_cur = (mode_cur + array_length(idle_sprites)) % array_length(idle_sprites)
}