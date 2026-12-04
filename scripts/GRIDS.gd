class_name GridModel
extends RefCounted

enum Terrain { FLOOR, WALL}

const TERRAIN_DATA:= {
	Terrain.FLOOR: {"walkable": true, "cost": 1},
	Terrain.WALL: {"walkable": false, "cost": 0},
}

var grid_position: Vector2i

var terrain: Terrain = Terrain.FLOOR
var walkable: bool
var move_cost: int

var occupant: Node = null


func _init(pos: Vector2i = Vector2i.ZERO, terrain_type: Terrain = Terrain.FLOOR) -> void:
	grid_position = pos
	set_terrain(terrain_type)


func set_terrain(new_terrain: Terrain) -> void:
	return

func is_occupied() -> bool:
	return occupant != null

func is_enterable() -> bool:
	return walkable and not is_occupied()

func clear_occupant() -> void:
	occupant = null
