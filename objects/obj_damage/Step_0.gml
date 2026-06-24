if sprite_index = spr_enemy_damage_1 and (image_index = 2 or image_index = 13) {
	audio_play_sound(snd_tear, 1, 0)
}
if sprite_index = spr_enemy_damage_2 and (image_index = 2 or image_index = 13 or image_index = 24) {
	audio_play_sound(snd_tear, 1, 0)
}


if (sprite_index = spr_enemy_damage_1 and image_index = 24) or (sprite_index = spr_enemy_damage_2 and image_index = 34) {
	
	audio_play_sound(snd_damage, 1, 0)

	if !_enemy.violent_mode {
		_enemy.sprite_index = spr_mvb_taking_dmg
	}
	else {
		_enemy.sprite_index = spr_mvb_taking_dmg_static_hooded
	}
	alarm[1] = game_get_speed*0.005
	_enemy.x = _enemy_x-_enemy.sprite_width/2-20
	shake++
	
	var _damage = ((exp(-accuracy*accuracy/damage_miss)+exp(-40*accuracy*accuracy) + attack_type)*global.atk)*1/(_enemy.violent_mode+1)
	if (_enemy.hp - _damage) <= 100 {
		audio_stop_sound(snd_bounty_hunter_hunter)
	}
	_enemy.hp = max(0, _enemy.hp - _damage)
	var _text = instance_create_layer(_enemy_x, _enemy_y+20, "Instances_1", obj_damage_text)
	_text.damage = int64(_damage)+1

}
