// Скрипт общего правила прорисовки диалогов при взаимодействии с предметом на карте [В РАЗРАБОТКЕ]
function define_dialogue_position() {
	var _tgt_y = obj_player.y
	var _tgt_x = obj_player.x
	var _text_offset = -263

	if obj_player.y+240 > room_height { _tgt_y = room_height-240 }
	else if obj_player.y-240 < 0 { _tgt_y = 240 }
	if obj_player.x+320 > room_width { _tgt_x = room_width-320 }
	else if obj_player.x-320 < 0 { _tgt_x = 320 }
	
	return [_tgt_x, _tgt_y, _text_offset]
}

function draw_interaction_dialogue(_dialogue_line, _head){
	
	var _offsets = define_dialogue_position()
	
	obj_dialogue.curr_dialogue = _dialogue_line
	obj_dialogue.head = _head

	if obj_dialogue.head != HEADS.NONE { _offsets[2] = -130 }

	obj_dialogue.text_sentence_i = 0
	obj_player.block_movement = true
	obj_player.sprite_index = obj_player.idle_sprites[obj_player.f_f]
	instance_create_layer(_offsets[0]-288, _offsets[1]+64, "interface", obj_text_box)
	instance_create_layer(_offsets[0]+_offsets[2], _offsets[1]+94, "interface", obj_draw_dialogue)
}


// С зависимостью от выбора "USE", "INFO", "DROP"
function draw_stuff_dialogue(_item, _action) {
	var _offsets = define_dialogue_position()
	var _text = []

	switch (_action) {
		case "use":
			switch (_item.item_type) {
				case ITEM_TYPES.FOOD:
					_text = [" (Aurora ate the " + _item.full_name + ".)", " (HP restored.)"]
					break;
				case ITEM_TYPES.MAGIC:
					_text = [" (The " + _item.full_name + " can only be used in battle.)"]
					break;
				default:
					_text = [" (Aurora equipped the " + _item.full_name + ".)"]
					break;
			}
			break;

		case "info":
			_text = [" (" + _item.info + ")"]
			break;

		case "drop":
			_text = [" (Aurora dropped the " + _item.full_name + ".)"]
			break;
	}
	menu_destroy()

	obj_dialogue.curr_dialogue = _text
	obj_dialogue.head = HEADS.NONE
	obj_dialogue.text_sentence_i = 0

	instance_create_layer(_offsets[0]-288, _offsets[1]+64, "interface", obj_text_box)
	instance_create_layer(_offsets[0]+_offsets[2], _offsets[1]+94, "interface", obj_draw_dialogue)
}