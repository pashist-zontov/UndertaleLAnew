// В РАЗРАБОТКЕ

if keyboard_check_pressed(vk_enter) or keyboard_check_pressed(vk_shift) 
or keyboard_check_pressed(ord("X")) or keyboard_check_pressed(ord("Z")) {

	
	obj_player.block_movement = false
	io_clear()
	instance_destroy()
}