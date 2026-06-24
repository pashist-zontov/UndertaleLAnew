if (keyboard_check_pressed(ord("Z")) or keyboard_check_pressed(vk_enter))
and !(obj_player.block_movement) {
    if (once_flag != "" and variable_instance_get(obj_items_checked_achievement, once_flag)) { exit }
    if (once_flag != "") { variable_instance_set(obj_items_checked_achievement, once_flag, 1) }
    draw_interaction_dialogue(obj_dialogue.dialogue_db[$ dialogue_key], spec_head)
    if (grant_item >= 0) { item_pending = true }
}