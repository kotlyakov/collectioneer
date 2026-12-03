extends RigidBody3D

# Reversible one-axis compression. The floor-facing footprint stays fixed.
const REST_HEIGHT := 0.32
const MAX_COMPRESSION := 0.24
const FULL_LOAD_NEWTONS := 30.0

var compression := 0.0
@onready var collider: CollisionShape3D = $Collision
@onready var visual: MeshInstance3D = $Mesh

func _integrate_forces(state: PhysicsDirectBodyState3D) -> void:
	var local_up := state.transform.basis.y
	var overhead_impulse := 0.0
	for index in range(state.get_contact_count()):
		var impulse := state.get_contact_impulse(index)
		var contact := state.get_contact_local_position(index) - state.transform.origin
		if contact.dot(local_up) > 0.06:
			overhead_impulse += absf(impulse.dot(local_up))
	var load_newtons := overhead_impulse / state.step
	var next := move_toward(compression, compression_for_load(load_newtons), state.step * 1.5)
	if not is_equal_approx(compression, next):
		compression = next
		_apply_shape.call_deferred(next)

static func compression_for_load(newtons: float) -> float:
	return clampf(newtons / FULL_LOAD_NEWTONS, 0.0, 1.0) * MAX_COMPRESSION

func _apply_shape(value: float) -> void:
	var height := REST_HEIGHT * (1.0 - value)
	var shape := collider.shape as BoxShape3D
	shape.size.y = height
	collider.position.y = (height - REST_HEIGHT) * 0.5
	visual.position.y = collider.position.y
	visual.scale.y = height / REST_HEIGHT
