var _tgt_y = obj_player.y
var _tgt_x = obj_player.x
var _offset = -231

audio_play_sound(snd_fallen_angel, 1, 1)
obj_dialogue.curr_dialogue = obj_dialogue.dialogue_db.to_fl
obj_dialogue.head = HEADS.TORIEL
if obj_dialogue.head {
	_offset = -130
}
obj_dialogue.text_sentence_i = 0
instance_create_layer(_tgt_x+_offset, _tgt_y+94, "interface", obj_draw_dialogue_cutscene_1)
instance_create_layer(_tgt_x-288, _tgt_y+64, "interface", obj_text_box)
