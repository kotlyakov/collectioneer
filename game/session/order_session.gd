extends RefCounted

const BOX_COUNT := 100
const ITEM_COUNT := 1000
const CATALOG := [
	{"type": "bolt", "name": "Болт", "size_m": Vector3(0.06, 0.02, 0.02), "mass_kg": 0.03},
	{"type": "driver", "name": "Отвёртка", "size_m": Vector3(0.23, 0.04, 0.04), "mass_kg": 0.18},
	{"type": "banknote", "name": "Купюра", "size_m": Vector3(0.15, 0.001, 0.065), "mass_kg": 0.001},
	{"type": "jacket", "name": "Пиджак", "size_m": Vector3(0.36, 0.12, 0.29), "mass_kg": 0.65},
	{"type": "toy_car", "name": "Машинка", "size_m": Vector3(0.12, 0.06, 0.06), "mass_kg": 0.09},
	{"type": "book", "name": "Книга", "size_m": Vector3(0.22, 0.035, 0.15), "mass_kg": 0.45},
	{"type": "mug", "name": "Кружка", "size_m": Vector3(0.12, 0.10, 0.09), "mass_kg": 0.34},
	{"type": "ball", "name": "Мяч", "size_m": Vector3(0.19, 0.19, 0.19), "mass_kg": 0.31},
]

static func generate(seed_value: int) -> Dictionary:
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

	var orders: Array[Dictionary] = []
	var items: Array[Dictionary] = []
	for index in BOX_COUNT:
		var order_id := index + 1
		var required := {}
		for position in order_sizes[index]:
			var kind: String = CATALOG[random.randi_range(0, CATALOG.size() - 1)]["type"]
			required[kind] = required.get(kind, 0) + 1
			items.append({"id": items.size() + 1, "type": kind, "order_id": order_id})
		orders.append({"id": order_id, "required": required})
	return {"seed": seed_value, "orders": orders, "items": items}
