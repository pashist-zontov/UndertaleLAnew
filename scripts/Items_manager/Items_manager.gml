// СКРИПТ ДЛЯ УПРАВЛЕНИЯ ПРЕДМЕТАМИ (ПОКА ЧТО В РАМКАХ ИНТЕРФЕЙСА МЕНЮ)
// заметка: посмотреть логику использования предметов в бою...

function use_item(item_index) {
	var chosen_item = obj_player.player_inv[item_index]

	if chosen_item.item_type == ITEM_TYPES.FOOD {
		audio_play_sound(snd_heal_c, 1, 0)
		obj_player.HP = min(16 + obj_player.LV*4, obj_player.HP + chosen_item.hp)
		array_delete(obj_player.player_inv, item_index, 1)
	}
	else if chosen_item.item_type == ITEM_TYPES.MAGIC {
		audio_play_sound(snd_mg_equip, 1, 0)
		// battle-only gear — not consumed, nothing to apply in the overworld
	}
	else {
		array_delete(obj_player.player_inv, item_index, 1)
	}

	draw_stuff_dialogue(chosen_item, "use")
}

function info_item(item_index) {
	var chosen_item = obj_player.player_inv[item_index]
	draw_stuff_dialogue(chosen_item, "info")
}

function drop_item(item_index) {
	var chosen_item = obj_player.player_inv[item_index]
	audio_play_sound(snd_arrow, 1, 0)
	array_delete(obj_player.player_inv, item_index, 1)
	draw_stuff_dialogue(chosen_item, "drop")
}