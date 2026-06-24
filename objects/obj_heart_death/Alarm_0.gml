obj_fade_screen.fade = false
audio_stop_all()
obj_fade_screen.alarm[0] = game_get_speed*0.02

instance_create_layer(84, 280, "Instances_1", obj_battle_start_text)
obj_dialogue.text_sentence_i = 0
room_goto(rm_battle)
instance_destroy()