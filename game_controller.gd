extends Node2D
class_name GameController

static var This = null

static var CurrentGravity = 30.0
@onready var ship_root: Node2D = $ShipRoot

@export var SELECTED_LOADOUT : Array[Projectile] = []

enum PRIMARY_GAME_STAGES {
	LOADING,
	MENUS,
	PLAYING,
}

enum SECONDARY_GAME_STAGES {
	SELECTING_LOADOUT,
	SELECTING_CAPSULE,
	SELF_AIMING,
	SWING_AIMING,
	FIRED,
}

func _ready() -> void:
	Input.mouse_mode = Input.MOUSE_MODE_CONFINED
	This = self
	pass # Replace with function body.

func _process(delta: float) -> void:
	pass
