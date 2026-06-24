var _tgt_y = obj_player.y
var _tgt_x = obj_player.x
var _offset = -231

obj_dialogue.dialogue = obj_dialogue.dialogue_db.sm_1
obj_dialogue.head = HEADS.ALEXIS_1
if obj_dialogue.head {
	_offset = -130
}
obj_dialogue.text_sentence_i = 0
instance_create_layer(_tgt_x+_offset, _tgt_y+94, "interface", obj_draw_dialogue_cutscene_2)
instance_create_layer(_tgt_x-288, _tgt_y+64, "interface", obj_text_box)
