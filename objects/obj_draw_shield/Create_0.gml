audio_play_sound(snd_shield, 1, 0)
obj = instance_find(obj_battle_menu, 0)
obj.visible = false
obj.battle_bar.visible = false
obj.r_window.visible = false
enemy = instance_find(obj_enemy, 0)
player = instance_find(obj_heart_b, 0)
b_map = instance_find(obj_battle_map, 0)