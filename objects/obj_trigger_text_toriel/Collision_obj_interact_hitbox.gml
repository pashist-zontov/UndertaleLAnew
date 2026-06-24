if (keyboard_check_pressed(ord("Z")) or keyboard_check_pressed(vk_enter)) 
and !(obj_player.block_movement) and !obj_items_checked_achievement.toriel {
	obj_items_checked_achievement.toriel = 1
	draw_interaction_dialogue(obj_dialogue.dialogue_db.to_th_2, 4)
	if array_length(obj_player.player_inv) < 8 { array_push(obj_player.player_inv, obj_items.items[1]) }
}