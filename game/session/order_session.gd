extends RefCounted

const BOX_COUNT := 100
const ITEM_COUNT := 1000
const Accessories = preload("res://art/accessories_catalog.gd")
const Household = preload("res://art/household_catalog.gd")
const Toys = preload("res://art/toy_catalog.gd")
const Kitchen = preload("res://art/kitchen_catalog.gd")
const Stationery = preload("res://art/stationery_catalog.gd")
const Music = preload("res://art/music_catalog.gd")
const Garden = preload("res://art/garden_catalog.gd")
const Food = preload("res://art/food_catalog.gd")
const Sports = preload("res://art/sports_catalog.gd")
const Wardrobe = preload("res://art/wardrobe_catalog.gd")
const Vehicle = preload("res://art/vehicle_catalog.gd")
const Workshop = preload("res://art/workshop_catalog.gd")
const Electronics = preload("res://art/electronics_catalog.gd")
const Architecture = preload("res://art/architecture_catalog.gd")
const Animal = preload("res://art/animal_catalog.gd")
const Cleaning = preload("res://art/cleaning_catalog.gd")
const Field = preload("res://art/field_catalog.gd")
const Craft = preload("res://art/craft_catalog.gd")
const Astronomy = preload("res://art/astronomy_catalog.gd")
const Picnic = preload("res://art/picnic_catalog.gd")
const Travel = preload("res://art/travel_catalog.gd")
const Aquarium = preload("res://art/aquarium_catalog.gd")
const PetCare = preload("res://art/pet_care_catalog.gd")
const Postal = preload("res://art/postal_catalog.gd")
const Archive = preload("res://art/archive_catalog.gd")
const Weather = preload("res://art/weather_catalog.gd")
const AudioTools = preload("res://art/audio_tools_catalog.gd")
const TableGames = preload("res://art/table_games_catalog.gd")
const Cycling = preload("res://art/cycling_catalog.gd")
const Tailoring = preload("res://art/tailoring_catalog.gd")
const Bakery = preload("res://art/bakery_catalog.gd")
const Geology = preload("res://art/geology_catalog.gd")
const Seaside = preload("res://art/seaside_catalog.gd")
const Winter = preload("res://art/winter_catalog.gd")
const Wellness = preload("res://art/wellness_catalog.gd")
const Lighting = preload("res://art/lighting_catalog.gd")
const Woodshop = preload("res://art/woodshop_catalog.gd")
const Wellbeing = preload("res://art/wellbeing_catalog.gd")
const Agriculture = preload("res://art/agriculture_catalog.gd")
const OfficeMachine = preload("res://art/office_machine_catalog.gd")
const KitchenService = preload("res://art/kitchen_service_catalog.gd")
const SchoolLab = preload("res://art/school_lab_catalog.gd")
const BASE_CATALOG := [
	{"type": "bolt", "name": "Болт", "size_m": Vector3(0.06, 0.02, 0.02), "mass_kg": 0.03},
	{"type": "driver", "name": "Отвёртка", "size_m": Vector3(0.23, 0.04, 0.04), "mass_kg": 0.18},
	{"type": "banknote", "name": "Купюра", "size_m": Vector3(0.15, 0.001, 0.065), "mass_kg": 0.001},
	{"type": "jacket", "name": "Пиджак", "size_m": Vector3(0.36, 0.12, 0.29), "mass_kg": 0.65},
	{"type": "toy_car", "name": "Машинка", "size_m": Vector3(0.12, 0.06, 0.06), "mass_kg": 0.09},
	{"type": "book", "name": "Книга", "size_m": Vector3(0.22, 0.035, 0.15), "mass_kg": 0.45},
	{"type": "mug", "name": "Кружка", "size_m": Vector3(0.12, 0.10, 0.09), "mass_kg": 0.34},
	{"type": "ball", "name": "Мяч", "size_m": Vector3(0.19, 0.19, 0.19), "mass_kg": 0.31},
	{"type": "pencil", "name": "Карандаш", "size_m": Vector3(0.18, 0.012, 0.014), "mass_kg": 0.012},
	{"type": "eraser", "name": "Ластик", "size_m": Vector3(0.046, 0.015, 0.025), "mass_kg": 0.018},
	{"type": "ruler", "name": "Линейка", "size_m": Vector3(0.24, 0.006, 0.034), "mass_kg": 0.022},
	{"type": "scissors", "name": "Ножницы", "size_m": Vector3(0.15, 0.021, 0.065), "mass_kg": 0.057},
	{"type": "glue", "name": "Клей-карандаш", "size_m": Vector3(0.035, 0.1, 0.035), "mass_kg": 0.045},
	{"type": "tape", "name": "Моток скотча", "size_m": Vector3(0.071, 0.025, 0.071), "mass_kg": 0.031},
	{"type": "stapler", "name": "Степлер", "size_m": Vector3(0.12, 0.052, 0.034), "mass_kg": 0.115},
	{"type": "brush", "name": "Кисточка", "size_m": Vector3(0.17, 0.015, 0.022), "mass_kg": 0.013},
	{"type": "paint_palette", "name": "Палитра", "size_m": Vector3(0.19, 0.012, 0.12), "mass_kg": 0.03},
	{"type": "domino", "name": "Домино", "size_m": Vector3(0.045, 0.013, 0.024), "mass_kg": 0.014},
	{"type": "dice", "name": "Игральная кость", "size_m": Vector3(0.028, 0.028, 0.028), "mass_kg": 0.01},
	{"type": "spinning_top", "name": "Юла", "size_m": Vector3(0.075, 0.104, 0.075), "mass_kg": 0.049},
	{"type": "train", "name": "Паровозик", "size_m": Vector3(0.14, 0.08, 0.063), "mass_kg": 0.11},
	{"type": "rocket", "name": "Ракета", "size_m": Vector3(0.063, 0.19, 0.063), "mass_kg": 0.062},
	{"type": "airplane", "name": "Самолётик", "size_m": Vector3(0.17, 0.042, 0.16), "mass_kg": 0.036},
	{"type": "boat", "name": "Кораблик", "size_m": Vector3(0.14, 0.085, 0.066), "mass_kg": 0.044},
	{"type": "drum", "name": "Барабан", "size_m": Vector3(0.1, 0.065, 0.1), "mass_kg": 0.095},
	{"type": "whistle", "name": "Свисток", "size_m": Vector3(0.057, 0.025, 0.026), "mass_kg": 0.019},
	{"type": "spoon", "name": "Ложка", "size_m": Vector3(0.16, 0.021, 0.039), "mass_kg": 0.034},
	{"type": "bottle", "name": "Бутылочка", "size_m": Vector3(0.053, 0.133, 0.053), "mass_kg": 0.057},
	{"type": "comb", "name": "Расчёска", "size_m": Vector3(0.15, 0.012, 0.044), "mass_kg": 0.02},
	{"type": "flashlight", "name": "Фонарик", "size_m": Vector3(0.13, 0.043, 0.043), "mass_kg": 0.083},
	{"type": "key", "name": "Ключ", "size_m": Vector3(0.061, 0.007, 0.024), "mass_kg": 0.011},
	{"type": "hat", "name": "Шляпка", "size_m": Vector3(0.19, 0.095, 0.17), "mass_kg": 0.043},
]

const CATALOG := (BASE_CATALOG + Accessories.ITEMS + Household.ITEMS + Toys.ITEMS
	+ Kitchen.ITEMS + Stationery.ITEMS + Music.ITEMS + Garden.ITEMS
	+ Food.ITEMS + Sports.ITEMS + Wardrobe.ITEMS + Vehicle.ITEMS + Workshop.ITEMS
	+ Electronics.ITEMS + Architecture.ITEMS + Animal.ITEMS + Cleaning.ITEMS + Field.ITEMS + Craft.ITEMS + Astronomy.ITEMS + Picnic.ITEMS + Travel.ITEMS + Aquarium.ITEMS + PetCare.ITEMS + Postal.ITEMS + Archive.ITEMS + Weather.ITEMS
	+ AudioTools.ITEMS + TableGames.ITEMS + Cycling.ITEMS
	+ Tailoring.ITEMS + Bakery.ITEMS + Geology.ITEMS
	+ Seaside.ITEMS + Winter.ITEMS + Wellness.ITEMS
	+ Lighting.ITEMS + Woodshop.ITEMS + Wellbeing.ITEMS
	+ Agriculture.ITEMS + OfficeMachine.ITEMS + KitchenService.ITEMS + SchoolLab.ITEMS)

const MODEL_CATALOGS := [Accessories, Household, Toys, Kitchen, Stationery, Music, Garden, Food, Sports, Wardrobe,
	Vehicle, Workshop, Electronics, Architecture, Animal, Cleaning, Field, Craft, Astronomy, Picnic, Travel, Aquarium, PetCare, Postal, Archive, Weather,
	AudioTools, TableGames, Cycling,
	Tailoring, Bakery, Geology,
	Seaside, Winter, Wellness,
	Lighting, Woodshop, Wellbeing,
	Agriculture, OfficeMachine, KitchenService, SchoolLab]

static func generate(seed_value: int, catalog: Array = CATALOG) -> Dictionary:
	var random := RandomNumberGenerator.new()
	random.seed = seed_value
	var order_sizes: Array[int] = []
	for index in BOX_COUNT:
		order_sizes.append(5 + index % 11)
	var remainder := ITEM_COUNT
	for size in order_sizes:
		remainder -= size
	for index in remainder:
		order_sizes[BOX_COUNT - 1 - index] += 1
	for index in range(BOX_COUNT - 1, 0, -1):
		var other := random.randi_range(0, index)
		var size := order_sizes[index]
		order_sizes[index] = order_sizes[other]
		order_sizes[other] = size

	# Cover the entire catalog before any type is repeated. Once the catalog
	# reaches 1000 entries, this yields exactly one of each type per room.
	var deck := PackedInt32Array()
	for index in ITEM_COUNT:
		deck.append(index % catalog.size())
	for index in range(deck.size() - 1, 0, -1):
		var other := random.randi_range(0, index)
		var entry := deck[index]
		deck[index] = deck[other]
		deck[other] = entry

	var orders: Array[Dictionary] = []
	var items: Array[Dictionary] = []
	for index in BOX_COUNT:
		var order_id := index + 1
		var required := {}
		for position in order_sizes[index]:
			var kind: String = catalog[deck[items.size()]]["type"]
			required[kind] = required.get(kind, 0) + 1
			items.append({"id": items.size() + 1, "type": kind, "order_id": order_id})
		orders.append({"id": order_id, "required": required})
	return {"seed": seed_value, "orders": orders, "items": items}
