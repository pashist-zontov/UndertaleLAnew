if (keyboard_check_pressed(ord("Z")) or keyboard_check_pressed(vk_enter)) 
and !(obj_player.block_movement) {
	audio_play_sound(snd_power, 1, 0)
	obj_dialogue.spells[0].found = 1
	draw_interaction_dialogue(obj_dialogue.dialogue_db.column_dark, 0)
}