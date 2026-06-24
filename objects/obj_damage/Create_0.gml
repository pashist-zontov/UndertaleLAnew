depth = 20
var _map =  instance_find(obj_battle_map, 0)
var _line_x =_map.bar_line_x - _map.offtop_x/2
var _x_fixed = _line_x + sprite_get_width(spr_attack_line) / 2
_enemy = instance_find(obj_enemy, 0)
_enemy_x = _enemy.x + _enemy.sprite_width/2
_enemy_y = _enemy.y + _enemy.sprite_height/12
//show_debug_message(_x_fixed)
var _damage_crit = 0.16
damage_miss = 0.4
var _bar_size = sprite_get_width(spr_attack_bar)
accuracy = abs(_x_fixed/ _bar_size - 0.5)
//show_debug_message(accuracy)
shake = 0

if accuracy > damage_miss {
	attack_type = 0
	instance_create_layer(_enemy_x, _enemy_y, "Instances_1", obj_damage_text)
}
else if accuracy > _damage_crit {
	attack_type = 0.2
	sprite_index = spr_enemy_damage_1
}
else {
	attack_type = 0.5
	sprite_index = spr_enemy_damage_2
}
//show_debug_message(attack_type)