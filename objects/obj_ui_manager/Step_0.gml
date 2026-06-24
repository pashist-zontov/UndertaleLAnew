// Во время боя менеджер меню полностью неактивен (obj_player в этот момент не существует)
if (room == rm_battle) { exit }

// Пока открыт диалог с описанием/результатом предмета, меню не реагирует на ввод
if (instance_exists(obj_draw_dialogue)) { exit }

if (item_action_pending != "") { // use, info или drop
	with obj_heart_world { visible = false }
	current_state = E_MENU_STATE.MAIN
	obj_heart_world.vertical_sel = true
		
	item_action_pending = ""
	update_heart_world()
	exit
}

// За весь процесс проверяем сразу все используемые клавиши
var key_up = keyboard_check_pressed(vk_up)
var key_down = keyboard_check_pressed(vk_down)
var key_left = keyboard_check_pressed(vk_left)
var key_right = keyboard_check_pressed(vk_right)
var key_accept = keyboard_check_pressed(vk_enter) or keyboard_check_pressed(ord("Z"))
var key_cancel = keyboard_check_pressed(vk_shift) or keyboard_check_pressed(ord("X"))
var key_appear = keyboard_check_pressed(vk_control) or keyboard_check_pressed(ord("C"))

var items_amount = array_length(obj_player.player_inv)
menu_config[E_MENU_STATE.INVENTORY].max_items = items_amount
var config = menu_config[current_state] // Главная конфигурация состояний
//show_debug_message("Выбор по вертикали: " + ((obj_heart_world.vertical_sel) ? "ДА" : "НЕТ"))

var item_index // Индекс выбранного в инвентаре предмета

// Открытие \ закрытие меню
if (key_appear) {
	if obj_player.block_movement {
		menu_destroy()
		current_state = E_MENU_STATE.MAIN
		}
	else {
		menu_show()
		}
	audio_play_sound(snd_select, 1, 0)
}

// Скролл вниз
if (key_down) and !obj_heart_world.block_selection and obj_heart_world.vertical_sel {
	menu_idx++
	if (menu_idx >= config.max_items) {
		menu_idx = 0 // Зацикливание снизу
	}
	audio_play_sound(snd_select, 1, 0)
	update_heart_world()
}

// Скролл вверх
if (key_up) and !obj_heart_world.block_selection and obj_heart_world.vertical_sel {
	menu_idx--
	if (menu_idx < 0) {
		menu_idx = config.max_items - 1 // Зацикливание сверху
	}
	audio_play_sound(snd_select, 1, 0)
	update_heart_world()
}

if (key_right) and !obj_heart_world.block_selection and !obj_heart_world.vertical_sel {
	menu_idx++
	if menu_idx >= config.max_items { menu_idx = 0 } // Зацикливание справа
	audio_play_sound(snd_select, 1, 0)
	update_heart_world()
}

if (key_left) and !obj_heart_world.block_selection and !obj_heart_world.vertical_sel {
	menu_idx--
	if menu_idx < 0 { menu_idx = config.max_items - 1 } // Зацикливание слева
	audio_play_sound(snd_select, 1, 0)
	update_heart_world()
}





// Переход на шаг назад 
if (key_cancel) and instance_exists(obj_menu_box_1) {
	if (config.prev_state != noone) {
		menu_pop()
		current_state = config.prev_state
	} else {
		// Закрытие меню
		menu_destroy()
	}
	update_heart_world() // Как-нибудь можно исправить тот факт, что Shift и Enter выполняют
	// процедуры ДО смены состояния, а обновление позиции сердца - после. Поэтому пришлось
	// запихнуть вызов процедуры для шифта сюда, а для энтера - в menu_push
}

if (key_accept) and instance_exists(obj_menu_box_1) {
	menu_push()
	audio_play_sound(snd_confirm, 1, 0)
}