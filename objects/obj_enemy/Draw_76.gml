
switch sprite_index {
	case enemy_data.sprites.throw_x1:{
		image_speed = throw_speed
		if throw_counter < 4 - (1-throw_speed)*4 {
			//show_debug_message(image_index)
			if abs(image_index-8)<0.5 and !throw_block {
				audio_play_sound(snd_arrow, 1, 0, 1, 0, random_range(1.7,2))
				throw_block = 1
				var _player = instance_find(obj_heart_b,0)
				var _x_v = x+35
				var _y_v = y+150
				var _angle = arctan2(_y_v-_player.y,_player.x-_x_v)
				//show_debug_message(_angle)
				var _sh = instance_create_layer(x+35,y+150,"Instances_2",obj_shuriken_b)
				_sh.alpha = _angle
				throw_counter++
			}
		}
		// Софт-лок (нет else`а)
		else if abs(image_index-13)<0.5 {
			
			if obj_heart_b.shield_duration {
				obj_heart_b.shield_duration--
			}
			else {
				obj_heart_b.resist = 0
			}
			if !violent_mode {
				sprite_index = enemy_data.sprites.hood_off
				image_speed = 1
				image_index = 0
			}
			else {
				if !audio_is_playing(snd_decaying_deceipt_boss) {
					audio_play_sound(snd_decaying_deceipt_boss, 1, 1)
				}
				sprite_index = enemy_data.sprites.breathing_cape
				image_index = 32
			}
			throw_counter = 0
		}
		break	
	}
	
	
	case enemy_data.sprites.throw_x3:{
		image_speed = throw_speed
		if throw_counter < 3 - (1-throw_speed)*4 {
			show_debug_message(image_index)
			if abs(image_index-10)<0.5 and !throw_block {
				audio_play_sound(snd_arrow, 1, 0, 1, 0, random_range(1.7,2))
				throw_block = 1
				var _player = instance_find(obj_heart_b,0)
				var _x_v = x+35
				var _y_v = y+150
				var _angle = arctan2(_y_v-_player.y,_player.x-_x_v)
				//show_debug_message(_angle)
				var _sh = instance_create_layer(x+35,y+150,"Instances_2",obj_shuriken_b)
				_sh.alpha = _angle
				_sh = instance_create_layer(x+35,y+150,"Instances_2",obj_shuriken_s)
				_sh.alpha = _angle - pi/12
				_sh = instance_create_layer(x+35,y+150,"Instances_2",obj_shuriken_s)
				_sh.alpha = _angle + pi/12
				throw_counter++
			}
		}
		else if abs(image_index-18)<0.5 {
			
			if obj_heart_b.shield_duration {
				obj_heart_b.shield_duration--
			}
			
			else {
				obj_heart_b.resist = 0
			}
			if !violent_mode {
				sprite_index = enemy_data.sprites.hood_off
				image_speed = 1
				image_index = 0
			}
			else {
				if !audio_is_playing(snd_decaying_deceipt_boss) {
					audio_play_sound(snd_decaying_deceipt_boss, 1, 1)
				}
				sprite_index = enemy_data.sprites.breathing_cape
				image_index = 32
			}
			throw_counter = 0
		}
		break	
	}
}