// ПРОЦЕДУРА ПОДЪЁМА СЛЕДУЮЩЕГО СОСТОЯНИЯ
function menu_push() { // ВАЖНО: Срабатывает ДО смены состояния (переопределяется здесь же)
	var item_index = 0
	
	switch current_state {
		case E_MENU_STATE.MAIN:
			if menu_idx == 0 { // STAT
				current_state = E_MENU_STATE.STATS_EXT
				obj_heart_world.block_selection = true
				instance_create_layer(obj_menu_box_1.x+169, obj_menu_box_1.y, "interface", obj_menu_box_2)
				instance_create_layer(obj_menu_box_1.x+198, obj_menu_box_1.y+21, "interface", obj_draw_stats_2)
			}
			else if menu_idx == 1 { // ITEM
				current_state = E_MENU_STATE.INVENTORY
				menu_idx = 0
				instance_create_layer(obj_menu_box_1.x+169, obj_menu_box_1.y, "interface", obj_menu_box_2)
				instance_create_layer(obj_menu_box_1.x+225, obj_menu_box_1.y+289, "interface", obj_draw_inventory_w)
			}
			else if menu_idx == 2 { // CELL
				// current_state = E_MENU_STATE.CELL
				audio_play_sound(snd_hurt1, 1, 0)
			}
			break;
		case E_MENU_STATE.INVENTORY:
			item_idx = menu_idx
			if array_length(obj_player.player_inv) == 0 { break; }
			show_debug_message(obj_player.player_inv[item_idx])
			current_state = E_MENU_STATE.ITEM_ACT
			menu_idx = 0
			obj_heart_world.vertical_sel = false
			break;
			
		case E_MENU_STATE.ITEM_ACT:
			if (item_idx >= 0 and item_idx < array_length(obj_player.player_inv)) {
				if menu_idx == 0 { use_item(item_idx); item_action_pending = "use" }   // USE
				else if menu_idx == 1 { info_item(item_idx); item_action_pending = "info" } // INFO
				else if menu_idx == 2 { drop_item(item_idx); item_action_pending = "drop" }  // DROP
			}
			else { show_debug_message(item_idx) }
			// menu state change is deferred until the dialogue box closes — see obj_ui_manager Step_0
			break;
	}
	update_heart_world()
}

// ПРОЦЕДУРА СНОСА ПОСЛЕДНЕГО СОСТОЯНИЯ
function menu_pop() { // ВАЖНО: процедура срабатывает ДО того, как состояние меняется на предыдущее
	switch current_state {
		case E_MENU_STATE.STATS_EXT:
			instance_destroy(obj_menu_box_2)
			menu_idx = 0
			break;
			
		case E_MENU_STATE.INVENTORY:
			instance_destroy(obj_menu_box_2)
			menu_idx = 1
			obj_heart_world.block_selection = false // На случай отсутствия предметов в инвентаре
			break;
		
		case E_MENU_STATE.CELL: // ... <-- аналогичная логика, что и с INVENTORY
			break;
		
		case E_MENU_STATE.ITEM_ACT:
			menu_idx = 0
			obj_heart_world.vertical_sel = true
			break;
	}
	update_heart_world()
	obj_heart_world.block_selection = false
}