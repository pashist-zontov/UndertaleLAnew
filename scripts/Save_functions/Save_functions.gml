// save_room — вызывается из звезды сохранения, передаёт её координаты.
// load_room  — вызывается из CreationCode каждой комнаты с точкой сохранения;
//              восстанавливает позицию игрока только сразу после загрузки сессии.

function save_room(pos_x, pos_y) {

	// Запись в оперативную структуру (для текущей сессии)
	var _roomStruct = {
		room_x : pos_x,
		room_y : pos_y,
	}
	if room == rm_fallen_down { global.roomData.rm_save1 = _roomStruct }
	if room == rm_home        { global.roomData.rm_save2 = _roomStruct }

	// Запись в INI — чтобы координаты пережили перезапуск игры
	ini_open("UndertaleLA.ini")
	ini_write_real("GENERAL", "SaveX", pos_x)
	ini_write_real("GENERAL", "SaveY", pos_y)
	ini_close()
}

function load_room() {

	// Срабатывает только один раз — сразу после загрузки файла сохранения
	if !global.just_loaded { exit }

	ini_open("UndertaleLA.ini")
	var _saved_room = ini_read_real("GENERAL", "Room",  -1)
	var _sx         = ini_read_real("GENERAL", "SaveX", -1)
	var _sy         = ini_read_real("GENERAL", "SaveY", -1)
	ini_close()

	// Применяем позицию только если это именно та комната, в которой сохранились
	if room == _saved_room and _sx != -1 {
		obj_player.x = _sx
		obj_player.y = _sy
		global.just_loaded = false
	}
}
