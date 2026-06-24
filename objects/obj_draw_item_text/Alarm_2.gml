array_delete(obj_battle_menu.inventory_items, obj_heart_b.y_pos, 1)
obj_heart_b.y_pos = 0
instance_destroy()
obj_heart_b.x = 264
obj_heart_b.y = 310
instance_create_layer(270, 310, "Instances_1", obj_draw_inventory_b)
obj_heart_b.block_selection = false
