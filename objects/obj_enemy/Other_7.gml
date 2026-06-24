throw_block = 0
switch sprite_index {

	case enemy_data.sprites.hood_on:{
		sprite_index = choose(enemy_data.sprites.throw_x1, enemy_data.sprites.throw_x3)
		break
	}
	case enemy_data.sprites.violent:{
		sprite_index = enemy_data.sprites.violent_static
		obj_dialogue.actions[1].text = obj_dialogue.change_act_2
		obj_dialogue.dialogue_2 = obj_dialogue.flavour_text[2].text[3]
		obj_dialogue.dialogue = obj_dialogue.reaction_lines[13].text
		instance_create_layer(80, 80, "Instances_1", obj_draw_text_enemy)
		obj_draw_text_enemy.text_speed = 0.002
		throw_speed = enemy_data.violent_throw_speed
		while array_length(obj_battle_menu.acts) > 1 {
			array_pop(obj_battle_menu.acts)
		}
		break
	}
	case enemy_data.sprites.violent_static: {
		if attack {
			sprite_index = choose(enemy_data.sprites.throw_x1, enemy_data.sprites.throw_x3)
		}
		break
	}
	case enemy_data.sprites.idle:{
		if attack {
			sprite_index = enemy_data.sprites.hood_on
		}
		break
	}
	case enemy_data.sprites.breathing_cape:{
		if attack {
			
			while instance_exists(obj_shuriken) {
				instance_destroy(obj_shuriken)
			}
		
			attack = 0
		
			if instance_exists(obj_draw_hp) {
				obj_draw_hp.reverse = 1
			}
		
			var _b_map = instance_find(obj_battle_map, 0)
			_b_map.sprite_index = spr_border_anim_reversed
			_b_map.x -= 139
			var _b_heart = instance_find(obj_heart_b, 0)
		
			_b_heart.x = -40
			_b_heart.y = 440
		}
		break
	}
		
	case enemy_data.sprites.hood_off:{

		if pre_spare {
			spare = true
		}

		if spare {
			audio_stop_sound(snd_bounty_hunter_hunter)
			global.atk = 9999
			if instance_exists(obj_draw_hp) {
				obj_draw_hp.reverse = 1
			}
			attack = 0
			attack_block = true
			sprite_index = enemy_data.sprites.idle
			obj_dialogue.dialogue = obj_dialogue.reaction_lines[15].text
			instance_create_layer(80, 80, "Instances_1", obj_draw_text_enemy)
			while instance_exists(obj_shuriken) {
				instance_destroy(obj_shuriken)
			}
		}
		else if attack and turns = enemy_data.escape_turns and possible_to_spare and !violent_mode and !array_contains(obj_battle_menu.acts, obj_dialogue.actions[5]) and !array_contains(obj_battle_menu.acts, obj_dialogue.actions[6]) {
			audio_stop_sound(snd_bounty_hunter_hunter)
			if instance_exists(obj_draw_hp) {
				obj_draw_hp.reverse = 1
			}
			attack = 0
			attack_block = true
			escaped = 1
			sprite_index = enemy_data.sprites.idle
			obj_dialogue.dialogue = obj_dialogue.reaction_lines[14].text
			instance_create_layer(80, 80, "Instances_1", obj_draw_text_enemy)
			obj_heart_b.fade = 1
			while instance_exists(obj_shuriken) {
				instance_destroy(obj_shuriken)
			}

		}

		else if attack {

			sprite_index = enemy_data.sprites.idle
			
			attack = 0

			while instance_exists(obj_shuriken) {
				instance_destroy(obj_shuriken)
			}
		
			if instance_exists(obj_draw_hp) {
				obj_draw_hp.reverse = 1
			}
		
			var _b_map = instance_find(obj_battle_map, 0)
			_b_map.sprite_index = spr_border_anim_reversed
			_b_map.x -= 139
			var _b_heart = instance_find(obj_heart_b, 0)
		
			_b_heart.x = -40
			_b_heart.y = 440
		}
		break
	}
}