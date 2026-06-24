if (item_pending and !instance_exists(obj_draw_dialogue)) {
    item_pending = false
    if (array_length(obj_player.player_inv) < 8) {
        array_push(obj_player.player_inv, obj_items.items[grant_item])
    } else {
        draw_interaction_dialogue(obj_dialogue.dialogue_db[$ "too_many_items"], HEADS.NONE)
    }
}