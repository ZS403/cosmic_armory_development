extends Node2D
class_name GameController

static var This : GameController = null
static var CurrentGravity = 30.0
static var MouseIsOnButton : bool = false

var CurrentResources = 0:
	set(New):
		CurrentResources = max(0, New)
		
		if CurrentResources == 0:
			GUIController.This._ran_out_of_resources(true)
	
var CurrentKills = 0

var CurrentLevelPacked : PackedScene = null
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
@onready var ProjectileParent : Node2D = $PROJECTILE_PARENT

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
	
	for A in GameController.This.ProjectileParent.get_children():
		if A is Projectile:
			A.queue_free()
	
	CurrentLevelPacked = Level
	CurrentLevel = Level.instantiate()
	
	CurrentKills = 0
	CurrentResources = CurrentLevel.LevelResources
	self.add_child(CurrentLevel)
	
	GUIController.This._ran_out_of_resources(false)

func _reset_level():
	if CurrentLevelPacked:
		_load_level(CurrentLevelPacked)

func _on_delay_timeout() -> void:
	GUIController.This._sync_slots()
