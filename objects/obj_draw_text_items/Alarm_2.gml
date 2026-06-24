array_delete(obj_battle_menu.inventory_items, obj_heart_b.y_pos, 1)

obj_heart_b.y_pos = 0
/*
instance_create_layer(270, 310, "Instances_1", obj_draw_iq_b)
obj_heart_b.block_selection = false
obj.visible = true
obj.battle_bar.visible = true
obj.r_window.visible = true
*/
var _b_map = instance_create_layer(84, 280, "Instances_1", obj_battle_map)

if !enemy.violent_mode and !enemy.spare {
	obj_dialogue.dialogue = obj_dialogue.reaction_lines[choose(11, 12)].text
	obj_dialogue.dialogue_2 = obj_dialogue.flavour_text[2].text[choose(0, 1, 2)]
}

_b_map.sprite_index = spr_border_anim_normal
player.x = player.atk_start_x
player.y = player.atk_start_y
_b_map.phase = 4
instance_destroy()
