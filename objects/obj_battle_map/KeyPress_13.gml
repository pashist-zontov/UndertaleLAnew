
switch phase {
	case 0: {
		instance_create_layer(room_width/2-sprite_get_width(spr_enemy_damage_1)/2, 0, "Instances_1", obj_damage)
		phase = 1
	}
	default :
		break
}