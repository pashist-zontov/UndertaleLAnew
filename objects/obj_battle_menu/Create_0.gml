battle_bar = instance_create_layer(x+10,y+120,"Instances_1",obj_battle_bar)
r_window = instance_create_layer(x,y,"Instances",obj_battle_menu_r)
obj_d = instance_find(obj_dialogue, 0)
r_window.visible = false
start_x = x

inventory_items = []

array_copy(inventory_items, 0, obj_dialogue.inventory_items, 0, array_length(obj_dialogue.inventory_items))

acts = [obj_d.actions[1].found ? obj_d.actions[1] : obj_d.actions[0], obj_d.actions[2]]

block_rotation = false

obj_d.dialogue_2 = obj_d.flavour_text[1].text[0]

randomize()
global.hp = 20
global.hp_cap = 20
global.iq = 100
global.iq_cap = 100

global.atk = 10
global.def = 3
