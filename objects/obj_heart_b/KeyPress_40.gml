
if obj_battle_menu.block_rotation and !block_selection {
	switch obj_battle_bar.mode_cur {
		
		case 0:
			break
			
		case 1:
			if array_length(obj_battle_menu.acts) {
				audio_play_sound(snd_select, 1, 0)
				
				if y_pos < array_length(obj_battle_menu.acts) - 1 {
					y_pos += 1
					y += 24
				}
				
				else {
					y_pos = 0
					y -= 24*(array_length(obj_battle_menu.acts) - 1)
				}
			}
			break
			
		case 2:
		
			if array_length(obj_battle_menu.inventory_items) {
				audio_play_sound(snd_select, 1, 0)			
				
				if y_pos < array_length(obj_battle_menu.inventory_items) - 1 {
					y_pos += 1
					y += 24
				}
				
				else {
					y_pos = 0
					y -= 24*(array_length(obj_battle_menu.inventory_items) - 1)
				}
			}
			break
		
		case 3:
			break
			
		case 4:
			if array_length(obj_dialogue.spells) {
				
				if y_pos < array_length(obj_dialogue.spells) - 1 {
					y_pos += 1
					y += 24
				}
				
				else {
					y_pos = 0
					y -= 24*(array_length(obj_dialogue.spells) - 1)
				}
			}
			break
	}
}
