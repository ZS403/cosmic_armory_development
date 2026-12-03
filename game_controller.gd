extends Node2D
class_name GameController

static var This : GameController = null
static var CurrentGravity = 30.0
static var MouseIsOnButton : bool = false

var CurrentResources = 0:
	set(New):
		CurrentResources = max(0, New)
		
		if CurrentResources == 0:
			GUIController.This._ran_out_of_resources()
	
var CurrentKills = 0

var CurrentLevel : LevelRoot = null

# # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # 
# # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # 
# # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # 

@export var SELECTED_LOADOUT : Array[PackedScene] = []
@export var SELECTED_PROJECTILE : PackedScene = null

# # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # 
# # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # 
# # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # 

@onready var ShipRoot : Node2D = $ShipRoot

# # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # 
# # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # 
# # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # 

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

# # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # 
# # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # 
# # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # 

const PLANET_ROOT_1 = preload("uid://chjvoiu640qcn")

func _ready() -> void:
	Input.mouse_mode = Input.MOUSE_MODE_CONFINED
	This = self
	
	_load_level(PLANET_ROOT_1)

func _process(delta: float) -> void:
	pass

# # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # 
# # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # 
# # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # 

@onready var delay: Timer = $Delay

func _load_level(Level : PackedScene):
	if CurrentLevel: CurrentLevel.queue_free()
	CurrentLevel = PLANET_ROOT_1.instantiate()
	
	CurrentKills = 0
	CurrentResources = CurrentLevel.LevelResources
	self.add_child(CurrentLevel)

func _on_delay_timeout() -> void:
	GUIController.This._sync_slots()
