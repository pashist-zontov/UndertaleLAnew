obj_heart_b.x = 264
obj_heart_b.y = 302
block_rotation = true
obj_heart_b.block_selection = false
switch obj_battle_bar.mode_cur {
		
		case 0: //fight
			instance_create_layer(270, 302, "Instances_1", obj_draw_m_enemies)
			break
		
		case 1: //act
			instance_create_layer(270, 302, "Instances_1", obj_draw_m_actions)
			break
		
		case 2: //item
			
			instance_create_layer(270, 302, "Instances_1", obj_draw_m_inventory)
			break
		
		case 3: //mercy
			instance_create_layer(270, 302, "Instances_1", obj_draw_m_mercy)
			break
		
		case 4: //iq
			instance_create_layer(270, 302, "Instances_1", obj_draw_m_iq)
			break
	}