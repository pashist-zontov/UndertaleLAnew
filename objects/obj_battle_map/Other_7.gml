switch phase {
	case 2:{
		phase = 3
		x+=139

		if !enemy.dead and !enemy.spare {
			instance_create_layer(x + 10, y + 174, "Instances_1", obj_draw_hp)
		}
		if !enemy.violent_mode {
			if enemy.attack_first_time and enemy.hp != enemy.hp_cap {
				enemy.attack_first_time = 0
				enemy.prev_hp = enemy.hp
				obj_dialogue.curr_dialogue = obj_dialogue.reaction_lines[choose(1, 2)].text
				obj_dialogue.battle_dialogue = obj_dialogue.flavour_text[7].text[0]
			}
			else if enemy.attack_first_time = 0 and enemy.hp != enemy.prev_hp {
				enemy.possible_to_spare = 0
				while array_length(obj_battle_menu.acts) > 1 {
					array_pop(obj_battle_menu.acts)
				}
				enemy.throw_speed = 1
				audio_sound_pitch(snd_bounty_hunter_hunter, 1)
				obj_dialogue.actions[1].text = obj_dialogue.change_act
				
				obj_dialogue.curr_dialogue = obj_dialogue.reaction_lines[choose(1, 2)].text
				obj_dialogue.battle_dialogue = obj_dialogue.flavour_text[2].text[choose(0, 1, 2)]
			}
			else if !enemy.spare {
				obj_dialogue.curr_dialogue = obj_dialogue.reaction_lines[choose(1, 2)].text
				obj_dialogue.battle_dialogue = obj_dialogue.flavour_text[2].text[choose(0, 1, 2)]
			}
		}
		else if enemy.violent_mode and enemy.sprite_index = spr_mvb_breathing_cape {
			enemy.sprite_index = choose(spr_mvb_throw, spr_mvb_throw_x3)
			enemy.image_index = 0
			enemy.attack = 1
		}
		if array_length(obj_dialogue.curr_dialogue) and !enemy.violent_mode and !enemy.dead {
			instance_create_layer(80, 80, "Instances_1", obj_draw_text_enemy)
		}
		sprite_index = spr_border_a_s
		player.x = player.atk_start_x
		player.y = player.atk_start_y
		//player.x = x + (sprite_width - player.sprite_width)/2
		//player.y = y + (sprite_height - player.sprite_height)/2

		break
	}
	case 4:{
		phase = 3
		x+=139
		if !enemy.dead and !enemy.spare {
			instance_create_layer(x + 10, y + 174, "Instances_1", obj_draw_hp)
		}
		if array_length(obj_dialogue.dialogue) and !enemy.violent_mode and !enemy.dead {
			instance_create_layer(80, 80, "Instances_1", obj_draw_text_enemy)
		}
		if enemy.violent_mode {
			enemy.sprite_index = choose(spr_mvb_throw, spr_mvb_throw_x3)
			enemy.image_index = 0
			enemy.attack = true
		}
		sprite_index = spr_border_a_s
		break
	}
}
switch sprite_index {
	case spr_border_anim_reversed:{
		var _heart_b = instance_find(obj_heart_b, 0)
		obj.visible = true
		obj.battle_bar.visible = true
		obj.r_window.visible = true
		obj.block_rotation = false
		obj.unselected = true
		_heart_b.block_selection = false
		instance_create_layer(270, 302, "Instances_1", obj_draw_m_flavour_text)
		instance_destroy()
	}
}