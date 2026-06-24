enum ITEM_TYPES {
	FOOD, // Хил
	ARMOR, // Статы к защите
	WEAPON, // Статы к атаке
	MAGIC // Уникальная экипировка с расходом IQ [см. боевую систему]
}

items = [
	{
		item_type: ITEM_TYPES.FOOD,
		name : "Gr. Science",
		full_name: "Granite of Science",
		hp : 10,
		iq : 0,
		info : "Even though it literally looks like a stone, it's strangely refreshing.",
	},

	{
		item_type: ITEM_TYPES.FOOD,
		name: "Cinn. Juice",
		full_name : "Cinnamon flavored juice",
		hp : obj_player.LV*4 + 16, // Для лора придумал систему,
		// что еда Ториель так же восстанавливает фулл хп.
		iq : 0,
		info : "It's so sweet that it takes a couple of minutes to fully drink.",
	},

	{
		item_type: ITEM_TYPES.MAGIC,
		name: "Batt. pancakes",
		full_name : "Battery-shaped pancakes",
		hp : 0,
		iq_req : 50,
		info : "For a brief moment, Aurora felt like she only has one shot at this battle.",
	},
]

spells = [
	{
		item_type: ITEM_TYPES.MAGIC,
		name : "IQ Shield\n30%",
		info : "A spell that creates a light barrier around its user.\n30% resistance for 4 turns.",
		resist : 30,
		iq_req : 30,
		found : 0
	},
]