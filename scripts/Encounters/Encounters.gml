// Запускает бой с указанным enemy_id (см. obj_enemies_db).
// Повторяет ту же последовательность, что obj_heart_death/Alarm_0 и obj_trigger_cutscene_2/Alarm_11,
// но дополнительно сообщает obj_enemy, кого именно призывать.
function start_battle(_enemy_id) {
	global.next_enemy_id = _enemy_id

	// В отличие от триггеров смены комнаты, случайная встреча может произойти
	// без предшествующего instance_create_layer(..., obj_fade_screen) — создаём сами при необходимости
	if (!instance_exists(obj_fade_screen)) {
		instance_create_layer(obj_player.x, obj_player.y, "interface", obj_fade_screen)
	}

	obj_fade_screen.fade = false
	audio_stop_all()
	obj_fade_screen.alarm[0] = game_get_speed*0.02

	instance_create_layer(84, 280, "interface", obj_battle_start_text)
	obj_dialogue.text_sentence_i = 0
	room_goto(rm_battle)
}

// ТЕСТ: пока всегда возвращает Froggit. Позже здесь будет выбор
// из списка врагов, доступных для текущей комнаты/зоны.
function pick_random_enemy() {
	return "froggit"
}
