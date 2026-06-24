alarm[9] = game_get_speed*0.005
instance_create_layer(obj_player.x, obj_player.y, "interface", obj_fade_screen)
obj_fade_screen.image_alpha = 1
obj_fade_screen.fade = 1
obj_fade_screen.fade_v = 1