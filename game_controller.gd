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
@onready var ExplosionParent : Node2D = $EXPLOSION_PARENT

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

@onready var play_button: Button = $MainMenuUI/PlayButton

func _ready() -> void:
	Input.mouse_mode = Input.MOUSE_MODE_CONFINED
	This = self
	
	play_button.button_down.connect(_on_play_button_button_down)
	
	#_load_level(PLANET_ROOT_1)

#func _process(delta: float) -> void:
#	pass

# # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # 
# # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # 
# # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # 

@onready var delay: Timer = $Delay

var LOADED_TIME = 0

func _load_level(Level : Variant):
	LOADED_TIME = Time.get_unix_time_from_system()
	
	_gameplay_screen_open()
	if CurrentLevel: CurrentLevel.queue_free()
	CurrentLevelPacked = null
	
	for A in GameController.This.ProjectileParent.get_children():
		if A is Projectile:
			A.queue_free()
	
	for A in GameController.This.ExplosionParent.get_children():
		if A is Explosion:
			A.queue_free()
	
	CurrentKills = 0
	GUIController.This._ran_out_of_resources(false)
	
	if Level is PackedScene: 
		CurrentLevelPacked = Level
		CurrentLevel = Level.instantiate()
		
		CurrentResources = CurrentLevel.LevelResources
		self.add_child(CurrentLevel)

func _reset_level():
	if CurrentLevelPacked:
		_load_level(CurrentLevelPacked)

func _on_delay_timeout() -> void:
	GUIController.This._sync_slots()

@onready var main_menu_ui: Control = $MainMenuUI
@onready var level_select_ui: Control = $LevelSelectUI

# # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # 
# # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # 
# # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # 

@onready var game_ui_root: GUIController = $GameUI_Root
@onready var ship_root: ShipController = $ShipRoot

func _on_play_button_button_down() -> void:
	print("Play button pressed")
	main_menu_ui.visible = false
	game_ui_root.visible = false
	_open_level_select()

func _open_level_select():
	_load_level(null)
	
	main_menu_ui.visible = false
	game_ui_root.visible = false
	ship_root.visible = false
	level_select_ui.visible = true

func _gameplay_screen_open():
	GUIController.This._fade_ui()
	
	main_menu_ui.visible = false
	level_select_ui.visible = false
	
	game_ui_root.visible = true
	ship_root.visible = true

# # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # 
# # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # 
# # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # 

const PLANET_ROOT_1 = preload("uid://c7yskpjhlsa6i")
const PLANET_ROOT_2 = preload("uid://bdegna0h0b26y")
const PLANET_ROOT_3 = preload("uid://cwxws6k3h3dc3")
const PLANET_ROOT_4 = preload("uid://ckx2nowg0wxd0")
const PLANET_ROOT_5 = preload("uid://chjvoiu640qcn")
const PLANET_ROOT_6 = preload("uid://bmx7wdah20evc")
const PLANET_ROOT_7 = preload("uid://vipun4y7p62a")
const PLANET_ROOT_8 = preload("uid://ct8rneptw7hyv")

func _on_lv_1_pressed() -> void:
	_load_level(PLANET_ROOT_1)

func _on_lv_2_pressed() -> void:
	_load_level(PLANET_ROOT_2)

func _on_lv_3_pressed() -> void:
	_load_level(PLANET_ROOT_3)

func _on_lv_4_pressed() -> void:
	_load_level(PLANET_ROOT_4)

func _on_lv_5_pressed() -> void:
	_load_level(PLANET_ROOT_5)

func _on_lv_6_pressed() -> void:
	_load_level(PLANET_ROOT_6)

func _on_lv_7_pressed() -> void:
	_load_level(PLANET_ROOT_7)

func _on_lv_8_pressed() -> void:
	_load_level(PLANET_ROOT_8)

# # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # 
# # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # 
# # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # 

func _on_quit_button_pressed() -> void:
	self.get_tree().quit(0)
