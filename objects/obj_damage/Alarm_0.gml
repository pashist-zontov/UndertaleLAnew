_enemy.x = _enemy_x-_enemy.sprite_width/2-20
if shake < 4 {
	alarm[1] = game_get_speed*0.005
	shake++
}
else if shake >= 4 and _enemy.hp > 99 {
	shake = 0
	_enemy.x = _enemy_x-_enemy.sprite_width/2
	_enemy.sprite_index = spr_mvb_breathing
	instance_destroy()
}
else if shake >= 4 and _enemy.hp <= 0 and _enemy.violent_mode {
	audio_stop_sound(snd_decaying_deceipt_boss)
	_enemy.x = _enemy_x-_enemy.sprite_width/2
	_enemy.visible = false
	_enemy.dead = true
	obj_heart_b.fade = 1
	obj_heart_b.sub = 0.02
	instance_create_layer(_enemy.x, _enemy.y, "Instances_1", obj_enemy_death)
	obj_enemy_death.sprite = spr_mvb_taking_dmg_static_hooded
}
else if shake >= 4 and _enemy.hp <= 0 and !_enemy.violent_mode {
	audio_stop_sound(snd_bounty_hunter_hunter)
	_enemy.x = _enemy_x-_enemy.sprite_width/2
	_enemy.visible = false
	_enemy.dead = true
	obj_heart_b.fade = 1
	obj_heart_b.sub = 0.02
	instance_create_layer(_enemy.x, _enemy.y, "Instances_1", obj_enemy_death)
	obj_enemy_death.sprite = spr_mvb_taking_dmg
}
else if shake >= 4 and _enemy.hp <= 99 and !_enemy.violent_mode {
	
	shake = 0
	_enemy.sprite_index = spr_mvb_hood_violent
	_enemy.x = _enemy_x-_enemy.sprite_width/2
	_enemy.violent_mode = 1

	instance_destroy()
}
else if shake >= 4 and _enemy.hp <= 99 and _enemy.violent_mode {
	shake = 0
	_enemy.x = _enemy_x-_enemy.sprite_width/2
	alarm[2] = game_get_speed*0.03
}