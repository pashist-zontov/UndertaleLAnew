if sprite_index = spr_spared_anim {
	sprite_index = -1 
	instance_create_layer(320, 240, "Instances_1", obj_fade_screen)
	obj_fade_screen.fade = true
	obj_fade_screen.adding = 0.025
	alarm[0] = game_get_speed*0.04
}