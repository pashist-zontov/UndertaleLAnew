depth = 25

hold_timer = 0
hold_duration = 2

ts_collision = layer_tilemap_get_id("collision")

idle_sprites = [spr_d, spr_u, spr_r, spr_l]
idle_sprites_g = [spr_d_g, spr_u, spr_r_g, spr_l_g]

cycle_sprites = [spr_cycle_d, spr_cycle_u, spr_cycle_r, spr_cycle_l]
cycle_sprites_g = [spr_cycle_d_g, spr_cycle_u, spr_cycle_r_g, spr_cycle_l_g]

block_movement = false

player_inv = []

load_data()