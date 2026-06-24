if !obj_heart_b.block_selection {
	
	if unselected {
		unfolded = false
	}
	
	else {
		unselected = true
		obj_heart_b.x = -40
		obj_heart_b.y = 440
		obj_heart_b.y_pos = 0
		block_rotation = false
		instance_create_layer(270, 302, "Instances_1", obj_draw_m_flavour_text)
	}
}