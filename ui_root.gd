extends Control
class_name GUIController

# # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # 
# # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # 
# # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # 

static var This : GUIController = null

@onready var h_flow_container: HFlowContainer = $HotbarPanel/HFlowContainer
@onready var RegularFireContainer: CapsuleContainer = $HotbarPanel/HFlowContainer/RegularFireContainer
@onready var projectile_container_1: CapsuleContainer = $HotbarPanel/HFlowContainer/ProjectileContainer1
@onready var projectile_container_2: CapsuleContainer = $HotbarPanel/HFlowContainer/ProjectileContainer2
@onready var projectile_container_3: CapsuleContainer = $HotbarPanel/HFlowContainer/ProjectileContainer3
@onready var projectile_container_4: CapsuleContainer = $HotbarPanel/HFlowContainer/ProjectileContainer4

@onready var deaths_label: RichTextLabel = $DeathsPanel/DeathsLabel
@onready var resource_label: RichTextLabel = $HotbarPanel/ResourceLabel
@onready var capsule_name: RichTextLabel = $HotbarPanel/CapsuleName
@onready var capsule_desc: RichTextLabel = $HotbarPanel/CapsuleDesc

# # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # 
# # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # 
# # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # 

@onready var PROJECTILE_CONTAINERS : Array[CapsuleContainer] = [
	RegularFireContainer, 
	projectile_container_1,
	projectile_container_2,
	projectile_container_3,
	projectile_container_4]

@export var SELECTED_CONTAINER : CapsuleContainer = null:
	set(New):
		#print("SELECTED_CONTAINER CHANGED!")
		if New is CapsuleContainer and New.ProjectileInSlot is PackedScene:
			GameController.This.SELECTED_PROJECTILE = New.ProjectileInSlot
			
			var Proj : Projectile = GameController.This.SELECTED_PROJECTILE.instantiate()
			capsule_name.text = "[" + Proj.CapName.to_upper() + "]"
			capsule_name.add_theme_color_override("default_color", Proj.CapColor)
			
			capsule_desc.text = Proj.CapDesc
			capsule_desc.add_theme_color_override("default_color", Proj.CapColor)
			
			SELECTED_CONTAINER = New

@export var HOVERING_CONTAINER : CapsuleContainer = null

# # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # 
# # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # 
# # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # 

@onready var reset_button: Button = $RESET/ResetButton
@onready var shoot_button: Button = $FireButton/ShootButton
@onready var next_level: Panel = $NEXT_LEVEL
@onready var next_lvl_button: Button = $NEXT_LVL_BUTTON

func _ready() -> void:
	GUIController.This = self
	
	_sync_slots()
	reset_button.button_down.connect(_reset_pressed)
	shoot_button.button_down.connect(_shoot_pressed)

func _process(_DT : float) -> void:
	for Con in PROJECTILE_CONTAINERS:
		if Con is not CapsuleContainer: continue
	
	if GameController.This.CurrentLevel:
		resource_label.text = var_to_str(GameController.This.CurrentResources)
		
		deaths_label.text = var_to_str(GameController.This.CurrentKills) + "/" + var_to_str(GameController.This.CurrentLevel.LevelKillGoal)
		if GameController.This.CurrentKills >= GameController.This.CurrentLevel.LevelKillGoal:
			next_level.visible = true
			next_lvl_button.visible = true
		else:
			next_level.visible = false
			next_lvl_button.visible = false
	
	if HOVERING_CONTAINER:
		GameController.This.MouseIsOnButton = true
	else:
		GameController.This.MouseIsOnButton = false

# # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # 
# # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # 
# # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # 

@onready var ran_out: Panel = $RAN_OUT

func _ran_out_of_resources(Bool : bool):
	if Bool == true:
		ran_out.visible = true
		h_flow_container.visible = false
		capsule_name.visible = false
	else:
		ran_out.visible = false
		h_flow_container.visible = true
		capsule_name.visible = true

func _sync_slots() -> void:
	var Counter = 0
	
	#print("SYNCING SLOTS...")
	
	if not PROJECTILE_CONTAINERS.get(1) or not GameController.This: 
		#print("NOT LOADED?")
		return
	
	for Con in PROJECTILE_CONTAINERS:
		var ProjScene = GameController.This.SELECTED_LOADOUT.get(Counter)
		
		if ProjScene: 
			#print("SYNCING PROJECTILE IN SLOT! ", ProjScene)
			Con.ProjectileInSlot = ProjScene
		
		Con._sync_visual()
		Counter += 1

func _reset_pressed():
	GameController.This._reset_level()

@onready var shoot_animator: AnimationPlayer = $FireButton/ShootAnimator

func _shoot_pressed():
	if ShipController.This._on_clicked_shoot_button():
		shoot_animator.play("RESET")
		shoot_animator.play("shoot")

func _on_leave_button_pressed() -> void:
	GameController.This._open_level_select()

func _on_next_lvl_button_pressed() -> void:
	print("NEXT LEVEL PRESSED ", GameController.This.CurrentLevel.LevelSequel)
	if GameController.This.CurrentLevel.LevelSequel is PackedScene:
		print("LOADING NEXT LEVEL.....")
		GameController.This._load_level(GameController.This.CurrentLevel.LevelSequel)
	else:
		print("NO SEQUEL LEVEL SET?")
		GameController.This._open_level_select()

@onready var fade_animation_player: AnimationPlayer = $FADE/FadeAnimationPlayer

func _fade_ui():
	fade_animation_player.play("FADE")
