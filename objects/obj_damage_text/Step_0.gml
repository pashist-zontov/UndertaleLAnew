if timer <= anim_time {
	y = start_y + 0.15*damage/global.atk*timer*(timer-anim_time)
	timer++
	
}
else {
	if !alarmed {
		alarm[0] = game_get_speed*0.01
		alarmed = true	
	}
}