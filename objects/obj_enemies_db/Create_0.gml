// БАЗА ДАННЫХ ПРОТИВНИКОВ
// Каждый ключ — enemy_id, который obj_enemy получает перед event_inherited()
// (см. дочерние объекты obj_enemy1, obj_enemy2 и т.д.)

enemies = {
	// ШАБЛОН ДЛЯ КАСТОМНОГО ПРОТИВНИКА
	// new_enemy_id : {
	//     name : "...",
	//     hp : 0,
	//     possible_to_spare : 1,
	//     throw_speed : 1,
	//     violent_throw_speed : 1,
	//     escape_turns : 10,
	//     sprites : {
	//         idle : spr_...,
	//         throw : spr_...,
	//         violent : spr_...,
	//     }
	// },
	
	alexis : {
		name : "Alexis",

		hp : 200,
		possible_to_spare : 1,
		throw_speed : 1,
		violent_throw_speed : 1.35,
		escape_turns : 10,

		sprites : {
			idle : spr_mvb_breathing,
			hood_on : spr_mvb_hood_on,
			hood_off : spr_mvb_hood_off,
			throw_x1 : spr_mvb_throw,
			throw_x3 : spr_mvb_throw_x3,
			violent : spr_mvb_hood_violent,
			violent_static : spr_mvb_violent_static,
			breathing_cape : spr_mvb_breathing_cape,
		}
	},

	froggit : {
		name : "Froggit",
		
		hp : 40,
		possible_to_spare : 1,
		throw_speed : 1,
		escape_turns : 10,
		
		sprites : {
			idle : spr_froggit_static,
			hood_on : spr_froggit_static,
			hood_off : spr_froggit_static,
			throw_x1 : spr_froggit_static,
			throw_x3 : spr_froggit_static,
			violent : spr_froggit_static,
			violent_static : spr_froggit_static,
			breathing_cape : spr_froggit_static,	
		}
	}
}
