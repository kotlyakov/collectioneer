extends RefCounted

const WIDTH := 0.90
const GAP := 0.02

# A single layer gives every slot its own unobstructed path through the opening.
static func arrange(sizes: Array[Vector3]) -> Dictionary:
	var slots: Array[AABB] = []
	var x := GAP
	var z := GAP
	var row_depth := 0.0
	var height := 0.0
	for size in sizes:
		if not size.is_finite() or size.x <= 0.0 or size.y <= 0.0 or size.z <= 0.0 or size.x > WIDTH - GAP * 2.0:
			return {}
		if x + size.x + GAP > WIDTH:
			x = GAP
			z += row_depth + GAP
			row_depth = 0.0
		slots.append(AABB(Vector3(x, 0.0, z), size))
		x += size.x + GAP
		row_depth = maxf(row_depth, size.z)
		height = maxf(height, size.y)
	return {"inside": Vector3(WIDTH, height + GAP, z + row_depth + GAP), "slots": slots}

static func validate(inside: Vector3, opening: Rect2, slots: Array[AABB]) -> bool:
	if not inside.is_finite() or inside.x <= 0.0 or inside.y <= 0.0 or inside.z <= 0.0:
		return false
	var container := AABB(Vector3.ZERO, inside)
	for index in slots.size():
		var slot := slots[index]
		if not slot.position.is_finite() or not slot.size.is_finite() or slot.size.x <= 0.0 or slot.size.y <= 0.0 or slot.size.z <= 0.0:
			return false
		if not container.encloses(slot):
			return false
		var footprint := Rect2(Vector2(slot.position.x, slot.position.z), Vector2(slot.size.x, slot.size.z))
		if not opening.encloses(footprint):
			return false
		for previous in index:
			if slot.intersects(slots[previous]):
				return false
			var other := slots[previous]
			var other_footprint := Rect2(Vector2(other.position.x, other.position.z), Vector2(other.size.x, other.size.z))
			if footprint.intersects(other_footprint):
				return false
	return true
