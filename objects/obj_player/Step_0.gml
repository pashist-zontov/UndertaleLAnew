

if !block_movement {
	if keyboard_check(ord("X")) or keyboard_check(vk_shift) {
		spd = run_spd
	}
	else {
		spd = base_spd
	}
	
	f_u = keyboard_check(vk_up) and not place_meeting(x, y-spd, [obj_info_stand, obj_fd_col_1, ts_collision])
	f_d = keyboard_check(vk_down) and not place_meeting(x, y+spd, [obj_info_stand, obj_fd_col_1, ts_collision])
	f_l = keyboard_check(vk_left) and not place_meeting(x-spd, y, [obj_info_stand, obj_fd_col_1, ts_collision])
	f_r = keyboard_check(vk_right) and not place_meeting(x+spd, y, [obj_info_stand, obj_fd_col_1, ts_collision])

	x += spd*(f_r-f_l)
	y += spd*(f_d-f_u)
	if f_d > f_u {
		f_f = 0
		sprite_index = cycle_sprites[f_f]
		
	}
	else if f_u > f_d {
		f_f = 1
		sprite_index = cycle_sprites[f_f]
		
	}
	else if f_r > f_l {
		f_f = 2
		sprite_index = cycle_sprites[f_f]	
		
	}
	else if f_l > f_r {
		f_f = 3
		sprite_index = cycle_sprites[f_f]
	}
	else{
		sprite_index = idle_sprites[f_f]
	}
}

// Закрытие окна зажатием клавиши ESC на две секунды (без спрайта)
if keyboard_check(vk_escape) {
	hold_timer += 1 / game_get_speed(gamespeed_fps)
	
	if hold_timer == hold_duration {
		game_end()
	}
}