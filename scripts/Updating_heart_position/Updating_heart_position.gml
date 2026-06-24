function update_heart_world() { // ВАЖНО: Срабатывает ПОСЛЕ смены состояния
	var cfg = menu_config[current_state]

	var _tgt_x = obj_player.x
	var _tgt_y = obj_player.y

	// Скомунизженно из Menu_visibility. Надо сделать общим скриптом обработки в будущем
	if _tgt_x + static_pos_x > room_width {
		_tgt_x = room_width-static_pos_x
	}
	else if _tgt_x + -static_pos_x < 0 {
		_tgt_x = static_pos_x
	}
	if _tgt_y + static_pos_y > room_height {
		_tgt_y = room_height-static_pos_y
	}
	else if _tgt_y - static_pos_y < 0 {
		_tgt_y = static_pos_y
	}

	var base_y = ht_base_y
	var base_x = ht_base_x
	var switch_y = ht_switch_y
	var switch_x = ht_switch_x
	
	if current_state == E_MENU_STATE.INVENTORY {
		if array_length(obj_player.player_inv) == 0 {
			// Промежуточная проверка на наличие предметов в инвентаре. Для удобства
			// программиста добавлена блокировка выбора (ЭТО В КОНТЕКСТЕ НАЛИЧИЯ ДАННЫХ, НЕ ОШИБКА)
			obj_heart_world.block_selection = true
		}
		base_x = _tgt_x + inv_layout.offset_x
		base_y = _tgt_y + inv_layout.offset_y
		switch_y = 30

	}
	else if current_state == E_MENU_STATE.ITEM_ACT {
		base_x = _tgt_x + choice_layout.offset_x
		base_y = _tgt_y + choice_layout.offset_y
	}
	
	if obj_heart_world.vertical_sel {
		obj_heart_world.x = base_x
		obj_heart_world.y = base_y + menu_idx * switch_y
	}
	else {
		obj_heart_world.x = base_x + menu_idx * switch_x
		obj_heart_world.y = base_y	
	}
}