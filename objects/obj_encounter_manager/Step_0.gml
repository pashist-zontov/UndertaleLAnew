// Во время боя счётчик не работает — obj_player в этот момент не существует
if (room == rm_battle) {
	prev_room = room
	exit
}

// Система активируется не раньше первого захода в rm_hallway
if (!encounters_enabled) {
	if (room == rm_hallway) { encounters_enabled = true }
	else {
		prev_room = room
		exit
	}
}

if (!instance_exists(obj_player)) { exit }

// Смена комнаты или блокировка движения (меню/диалог/катсцена) — сбрасываем точку
// отсчёта, чтобы телепортация между комнатами не считалась пройденным расстоянием
if (room != prev_room or obj_player.block_movement) {
	prev_room = room
	prev_x = obj_player.x
	prev_y = obj_player.y
	exit
}

traveled += point_distance(prev_x, prev_y, obj_player.x, obj_player.y)
prev_x = obj_player.x
prev_y = obj_player.y

while (traveled >= step_distance) {
	traveled -= step_distance
	steps++
}

if (steps >= steps_required) {
	steps = 0
	start_battle(pick_random_enemy())
}
