if (keyboard_check_pressed(ord("Z")) or keyboard_check_pressed(vk_enter)) 
and !(obj_player.block_movement) {
	draw_interaction_dialogue(obj_dialogue.dialogue_db.one_piece_guy, 0)
}