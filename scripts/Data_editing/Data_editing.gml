function save_data() {
	
	ini_open("UndertaleLA.ini")
	

	
	with obj_player {
		// Общая информация
		ini_write_real("GENERAL", "Room", Room)
		ini_write_real("GENERAL", "X", obj_player.x)
		ini_write_real("GENERAL", "Y", obj_player.y)
		
		// Информация Авроры
		ini_write_real("Aurora", "LV", LV)
		ini_write_real("Aurora", "HP", HP)
		ini_write_real("Aurora", "ATK", ATK)
		ini_write_real("Aurora", "DEF", DEF)
		ini_write_real("Aurora", "EXP", EXP)
		ini_write_real("Aurora", "Next", Next)
		ini_write_string("Aurora", "Weapon", Weapon)
		ini_write_string("Aurora", "Armor", Armor)
		ini_write_real("Aurora", "Gold", Gold)

	}
	
	ini_close()
	
	show_debug_message("ФАЙЛ 1 СОХРАНЁН")
	
}

function load_data() {
	
	ini_open("UndertaleLA.ini")
	
	with obj_player {
		// Общая информация
		Room = ini_read_real("GENERAL", "Room", 1)
		x = ini_read_real("GENERAL", "X", obj_player.x)
		y = ini_read_real("GENERAL", "Y", obj_player.y)

		// Информация Авроры (+ данные по умолчанию)
		LV = ini_read_real("Aurora", "LV", 1)
		HP = ini_read_real("Aurora", "HP", 20)
		ATK = ini_read_real("Aurora", "ATK", 3)
		DEF = ini_read_real("Aurora", "DEF", 0)
		EXP = ini_read_real("Aurora", "EXP", 0)
		Next = ini_read_real("Aurora", "Next", 100)
		Weapon = ini_read_string("Aurora", "Weapon", "Torn notebook")
		Armor = ini_read_string("Aurora", "Armor", "Broken glasses")
		Gold = ini_read_real("Aurora", "Gold", 0)
	}
	
	ini_close()
	global.just_loaded = true
	show_debug_message("ФАЙЛ 1 ЗАГРУЖЕН")
}