extends Control
class_name GUIController

static var This = null

@onready var RegularFireContainer: CapsuleContainer = $HFlowContainer/RegularFireContainer
@onready var projectile_container_1: CapsuleContainer = $HFlowContainer/ProjectileContainer1
@onready var projectile_container_2: CapsuleContainer = $HFlowContainer/ProjectileContainer2
@onready var projectile_container_3: CapsuleContainer = $HFlowContainer/ProjectileContainer3
@onready var projectile_container_4: CapsuleContainer = $HFlowContainer/ProjectileContainer4
@onready var projectile_container_5: CapsuleContainer = $HFlowContainer/ProjectileContainer5

var PROJECTILE_CONTAINERS : Array[CapsuleContainer] = [
	RegularFireContainer, 
	projectile_container_1,
	projectile_container_2,
	projectile_container_3,
	projectile_container_4,
	projectile_container_5]

var SELECTED_CONTAINER : CapsuleContainer = null;
var HOVERING_CONTAINER : CapsuleContainer = null;

func _ready() -> void:
	GUIController.This = self
	pass # Replace with function body.

func _process(delta: float) -> void:
	if HOVERING_CONTAINER:
		GameController.This.MouseIsOnButton = true
	pass
