if !instance_exists(obj_player) {
	exit
}

var _player_off_x = player.x
var _player_off_y = player.y + 14

if player.sprite_index = spr_cycle_d or player.sprite_index = spr_cycle_d_g {
	x = _player_off_x
	y = _player_off_y + offset
}
else if player.sprite_index = spr_cycle_u {
	x = _player_off_x
	y = _player_off_y - offset
}
if player.sprite_index = spr_cycle_l or player.sprite_index = spr_cycle_l_g {
	x = _player_off_x - offset
	y = _player_off_y
}
if player.sprite_index = spr_cycle_r or player.sprite_index = spr_cycle_r_g {
	x = _player_off_x + offset
	y = _player_off_y
}