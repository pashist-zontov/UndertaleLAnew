
if obj_battle_menu.block_rotation and !block_selection {

	
	switch obj_battle_bar.mode_cur {
		
		case 0:
			enemy.turns++
			audio_play_sound(snd_confirm, 1, 0)
			block_selection = true
			var _b_map = instance_create_layer(84, 280, "Instances_1", obj_battle_map)
			_b_map.phase = 0
			instance_destroy(obj_draw_m_enemies)
			x = -40
			y = 440
			break
			
		case 1:

			if array_length(obj_battle_menu.acts) {
				
				enemy.turns++
				audio_play_sound(snd_confirm, 1, 0)
				block_selection = true
				instance_create_layer(270, 302, "Instances_1", obj_draw_text_actions)
				instance_destroy(obj_draw_m_actions)
				x = -40
				y = 440
			}
			break
			
		case 2:

			if array_length(obj_battle_menu.inventory_items) {
				
				enemy.turns++
				audio_play_sound(snd_confirm, 1, 0)
				block_selection = true
				var _hp = obj_battle_menu.inventory_items[y_pos].hp
				instance_create_layer(270, 302, "Instances_1", obj_draw_text_items)
				instance_destroy(obj_draw_m_inventory)
				x = -40
				y = 440
			}
			break
		
		case 3:
			enemy.turns++
			audio_play_sound(snd_confirm, 1, 0)
			if enemy.spare {
				instance_create_layer(enemy.x + enemy.sprite_width/2 + 10, enemy.y + enemy.sprite_height/2, "Instances_1", obj_spare_anim)
				obj_draw_m_mercy.anim = true
				enemy.sprite_index = spr_mvb_taking_dmg
				enemy.image_alpha = 0.5
				block_selection = true
				obj_battle_menu.visible = false
				obj_battle_menu_r.visible = false
				obj_battle_bar.visible = false
			}
			else {

				if !enemy.violent_mode {
					obj_dialogue.dialogue_2 = obj_dialogue.flavour_text[2].text[choose(0, 1, 2)]
					enemy.image_index = 32
					enemy.attack = true
				}
				block_selection = true
				obj_dialogue.dialogue = []
				_b_map = instance_create_layer(84, 280, "Instances_1", obj_battle_map)
				_b_map.sprite_index = spr_border_anim_normal
				x = atk_start_x
				y = atk_start_y

				
				_b_map.phase = 4
				instance_destroy(obj_draw_m_mercy)
			}
			break
			
		case 4:
			if array_length(obj_dialogue.spells) and obj_dialogue.spells[y_pos].iq <= global.iq and obj_dialogue.spells[y_pos].found {
				enemy.turns++
				audio_play_sound(snd_confirm, 1, 0)
				block_selection = true;
				global.iq -= obj_dialogue.spells[y_pos].iq
				instance_create_layer(270, 302, "Instances_1", obj_draw_text_iq)
				instance_destroy(obj_draw_m_iq)
				x = -40
				y = 440
			}
			break
	}
}
