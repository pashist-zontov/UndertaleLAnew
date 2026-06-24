

/*
instance_create_layer(270, 310, "Instances_1", obj_draw_iq_b)
obj_heart_b.block_selection = false
obj.visible = true
obj.battle_bar.visible = true
obj.r_window.visible = true
*/


if !enemy.violent_mode {

	switch obj_battle_menu.acts[obj_heart_b.y_pos].triggers {
		case 0: {
			obj_dialogue.dialogue = obj_dialogue.reaction_lines[obj_battle_menu.acts[obj_heart_b.y_pos].triggers].text
			obj_dialogue.dialogue_2 = obj_dialogue.flavour_text[obj_battle_menu.acts[obj_heart_b.y_pos].triggers].text[0]
		
			break
		}
		case 3: {
			obj_dialogue.dialogue = obj_dialogue.reaction_lines[obj_battle_menu.acts[obj_heart_b.y_pos].triggers].text
			if obj_dialogue.actions[obj_battle_menu.acts[obj_heart_b.y_pos].triggers].found
			and !array_contains(obj_battle_menu.acts, obj_dialogue.actions[3])
			and !array_contains(obj_battle_menu.acts, obj_dialogue.actions[4])
			and !array_contains(obj_battle_menu.acts, obj_dialogue.actions[5])
			and !array_contains(obj_battle_menu.acts, obj_dialogue.actions[6])
			{
				obj_dialogue.dialogue_2 = obj_dialogue.flavour_text[obj_battle_menu.acts[obj_heart_b.y_pos].triggers].text[0]
				array_insert(obj_battle_menu.acts, obj_heart_b.y_pos + 1, obj_dialogue.actions[obj_battle_menu.acts[obj_heart_b.y_pos].triggers])
			}
			break
		}
		default: {
			obj_enemy.throw_speed -= 0.2
			audio_sound_pitch(snd_bounty_hunter_hunter, 1-(1-obj_enemy.throw_speed)/2)
			obj_dialogue.dialogue = obj_dialogue.reaction_lines[obj_battle_menu.acts[obj_heart_b.y_pos].triggers].text
			obj_dialogue.dialogue_2 = obj_dialogue.flavour_text[obj_battle_menu.acts[obj_heart_b.y_pos].triggers].text[0]
			if obj_dialogue.actions[obj_battle_menu.acts[obj_heart_b.y_pos].triggers].found {
				array_insert(obj_battle_menu.acts, obj_heart_b.y_pos + 1, obj_dialogue.actions[obj_battle_menu.acts[obj_heart_b.y_pos].triggers])
			
			}
			if obj_battle_menu.acts[obj_heart_b.y_pos].triggers == 6 {
				enemy.pre_spare = 1
			}
			array_delete(obj_battle_menu.acts, obj_heart_b.y_pos, 1)
		
			break
		}
		case 7: {
			enemy.escaped = true
			enemy.sprite_index = spr_mvb_taking_dmg
			obj_dialogue.dialogue = obj_dialogue.reaction_lines[7].text
			instance_create_layer(80, 80, "Instances_1", obj_draw_text_enemy)
			obj_battle_menu.visible = false
			obj_battle_bar.visible = false
			obj_battle_menu_r.visible = false
			obj_heart_b.visible = false
			obj_draw_enemy_hp.visible = false
			break
		}

	}

}
//show_debug_message(obj_dialogue.dialogue)
obj_heart_b.y_pos = 0
obj_dialogue.update_flag = 1

if !enemy.escaped {
	var _b_map = instance_create_layer(84, 280, "Instances_1", obj_battle_map)
	_b_map.sprite_index = spr_border_anim_normal
	_b_map.phase = 4
}
player.x = player.atk_start_x
player.y = player.atk_start_y

instance_destroy()
