if obj_heart_b.fade and image_alpha != 0 {
	image_alpha -= obj_heart_b.sub
}
else if image_alpha = 0 {
	instance_destroy()
}

switch phase {
	case 0:{
		bar_line_x-= (bar_line_x-offtop_x/2)*(bar_line_x-356)/2000 - 14.7/2
		if bar_line_x > 324+4/diss +  offtop_x/2{
			instance_create_layer(room_width/2-sprite_get_width(spr_enemy_damage_1)/2, 0, "Instances_1", obj_damage)
			phase = 1
		}
		break
	}
	case 1:{
		bar_width++
		
		if bar_width > 0.5/diss{
			sprite_index = spr_border_anim_normal
			phase = 2
		}
		break
	}
	case 2:{
		bar_width++
	}

	default:
		break
}