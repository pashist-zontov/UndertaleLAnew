if (keyboard_check_pressed(ord("Z")) or keyboard_check_pressed(vk_enter)) 
and !(obj_player.block_movement) and obj_items_checked_achievement.toriel {
	draw_interaction_dialogue(obj_dialogue.dialogue_db.to_th_3, 4)
}