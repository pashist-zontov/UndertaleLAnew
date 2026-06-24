if blink < 3 {
	alarm[10] = game_get_speed*0.003
	audio_play_sound(snd_battle_start,1,0)
	instance_create_layer(obj_player.x-9, obj_player.y-9, "interface", obj_heart_animation)
	blink++
}
else {
	audio_play_sound(snd_battlefall,1,0)
	obj_heart_animation.anim_flag = 1
	alarm[11] = game_get_speed*0.03
}