enum E_MENU_STATE {
	MAIN,
	STATS_EXT,
	INVENTORY,
	CELL,
	ITEM_ACT
}
ui_speed = game_get_speed*0.001

current_state = E_MENU_STATE.MAIN // Состояние по умолчанию
item_idx = -1 // Позиция выбранного предмета
menu_idx = 0 // Позиция выбора общего


ht_base_x = 0
ht_base_y = 0
ht_switch_x = 91
ht_switch_y = 39

menu_config = array_create(5)

// Меню
menu_config[E_MENU_STATE.MAIN] = {
	prev_state: noone, // noone <=> отсутствие окна меню
	max_items: 3 // STAT, ITEM, CELL
}

// Статы
menu_config[E_MENU_STATE.STATS_EXT] = {
	prev_state: E_MENU_STATE.MAIN,
	max_items: 0 // Это просто окно статов
}

// Список телефонов
menu_config[E_MENU_STATE.CELL] = {
	prev_state: E_MENU_STATE.MAIN,
	max_items: 0 // Количество зависит от общего числа персонажей с телефоном в игре. Пока 0
}

// Инвентарь
menu_config[E_MENU_STATE.INVENTORY] = {
	prev_state: E_MENU_STATE.MAIN,
	max_items: 8
}

// Действие с выбранным предметом
menu_config[E_MENU_STATE.ITEM_ACT] = {
	prev_state: E_MENU_STATE.INVENTORY,
	max_items: 3
}

// Булево значение блокировки возможности открытия меню при катсценах \ диалогах
block_menu_usage = false

// "" = нет ожидания; "info" = вернуться к списку предметов; "use"/"drop" = закрыть меню целиком
item_action_pending = ""

// Лэйаут координат для сердца
inv_layout = {
	offset_x: -60, // Базовые отступы выбора предмета относительно позиции игрока
	offset_y: -180
}

// Лэйаут координат для выбора действий серцем
choice_layout = { // Стартовая позиция - "USE"
	offset_x: -60, // Базовые отступы выбора действия после выбора предмета относительно позиции игрока
	offset_y: 72
}