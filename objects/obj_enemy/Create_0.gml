depth = 25

// Приоритет выбора противника:
// 1) global.next_enemy_id — выставляется start_battle() перед случайной/особой встречей
// 2) enemy_id — задаётся дочерним объектом (obj_enemy1, obj_enemy2, ...) ДО event_inherited()
// 3) "alexis" — если экземпляр obj_enemy размещён в комнате напрямую (как сейчас в rm_battle)
if (variable_global_exists("next_enemy_id") and global.next_enemy_id != "") {
	enemy_id = global.next_enemy_id
	global.next_enemy_id = ""
}
else if (!variable_instance_exists(id, "enemy_id")) {
	enemy_id = "alexis"
}
enemy_data = obj_enemies_db.enemies[$ enemy_id]
sprite_index = enemy_data.sprites.idle

attack = false
hp = enemy_data.hp
hp_cap = enemy_data.hp
prev_hp = hp
throw_counter = 0
pre_spare = false
spare = false
throw_speed = enemy_data.throw_speed
throw_block = 0
attack_block = 0
violent_mode = 0
possible_to_spare = enemy_data.possible_to_spare
attack_first_time = 1
turns = 0
escaped = false
dead = false
fade = 0
image_alpha = 1
