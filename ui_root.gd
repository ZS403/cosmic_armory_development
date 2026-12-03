extends Control
class_name GUIController

# # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # 
# # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # 
# # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # 

static var This : GUIController = null

@onready var RegularFireContainer: CapsuleContainer = $HotbarPanel/HFlowContainer/RegularFireContainer
@onready var projectile_container_1: CapsuleContainer = $HotbarPanel/HFlowContainer/ProjectileContainer1
@onready var projectile_container_2: CapsuleContainer = $HotbarPanel/HFlowContainer/ProjectileContainer2
@onready var projectile_container_3: CapsuleContainer = $HotbarPanel/HFlowContainer/ProjectileContainer3
@onready var projectile_container_4: CapsuleContainer = $HotbarPanel/HFlowContainer/ProjectileContainer4
@onready var projectile_container_5: CapsuleContainer = $HotbarPanel/HFlowContainer/ProjectileContainer5

# # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # 
# # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # 
# # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # 

var PROJECTILE_CONTAINERS : Array[CapsuleContainer] = [
	RegularFireContainer, 
	projectile_container_1,
	projectile_container_2,
	projectile_container_3,
	projectile_container_4,
	projectile_container_5]

@export var SELECTED_CONTAINER : CapsuleContainer = null
@export var HOVERING_CONTAINER : CapsuleContainer = null

# # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # 
# # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # 
# # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # 

func _ready() -> void:
	GUIController.This = self
	
	_sync_slots()

func _process(DT : float) -> void:
	for Con in PROJECTILE_CONTAINERS:
		if Con is not CapsuleContainer: continue
		
		if SELECTED_CONTAINER == Con:
			Con.top_level = true
		else:
			Con.top_level = false
	
	if HOVERING_CONTAINER:
		GameController.This.MouseIsOnButton = true
	else:
		GameController.This.MouseIsOnButton = false

# # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # 
# # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # 
# # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # 

func _sync_slots() -> void:
	var Counter = 0
	
	for Con in PROJECTILE_CONTAINERS:
		var ProjScene = GameController.This.SELECTED_LOADOUT.get(Counter)
		
		if ProjScene:
			print("PROJECTILE !!!!!")
			Con.ProjectileInSlot = ProjScene
		
		Con._sync_visual()
		
		Counter += 1
		
