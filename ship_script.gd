extends Node2D

# # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # 
# # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # 
# # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # 

var MousePos : Vector2 = Vector2.ZERO

@onready var CanonRoot = $ShipBody/CanonRoot
@onready var BarrelRoot : Node2D = $ShipBody/CanonRoot/BarrelRoot
@onready var barrel_sprite_2d: Sprite2D = $ShipBody/CanonRoot/BarrelRoot/BarrelSprite2D

@onready var ship_body: Node2D = $ShipBody

# # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # 
# # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # 
# # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # 

func _ready() -> void:
	pass

func _process(DT : float) -> void:
	_process_barrel_aiming(DT)
	
	var TIME = Time.get_unix_time_from_system()
	var SineY = sin((TIME + 161234) * 1.2) * 1.3;
	SineY += sin((TIME + 1614) * 1.3) * 1.7
	SineY += sin((TIME + 134) * 0.64) * 1.34
	
	ship_body.position.y = SineY
	
	var SineX = sin((TIME + 16234) * 1.7) * 1.5;
	SineX += sin((TIME + 114) * 1.3) * 1.7
	SineX += sin((TIME + 24) * 0.3) * 1.34
	
	ship_body.position.x = SineX

func _input(event):
	if event is InputEventMouseButton:
		#print("Mouse Click/Unclick at: ", event.position)
		if event.pressed:
			_on_clicked()
	elif event is InputEventMouseMotion:
		MousePos = event.position
		#print("Mouse Motion at: ", event.position)
	
	# Print the size of the viewport.
	#print("Viewport Resolution is: ", get_viewport().get_visible_rect().size)

# # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # 
# # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # 
# # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # 

var BarrelShotOffset = -45
var CurrentBarrelInsetPosition = 0

var ShipMoveOffset = -5
var CurrentShipMovePosition = 0

var LastLookingAt = Vector2.ZERO

func _process_barrel_aiming(DT):
	var LookingAt = MousePos
	
	CurrentBarrelInsetPosition = lerpf(CurrentBarrelInsetPosition, 0.0, DT * 5.0)
	barrel_sprite_2d.position.x = CurrentBarrelInsetPosition
	
	if GameController.This.MouseIsOnButton:
		LookingAt = LastLookingAt
	
	var BarrelTrans : Transform2D = BarrelRoot.global_transform
	var RotatedTrans = BarrelTrans.looking_at(LookingAt).get_rotation()
	
	var LerpedRotation = lerp(BarrelRoot.rotation, RotatedTrans, DT * 10.0)
	BarrelRoot.rotation = LerpedRotation
	BarrelRoot.rotation_degrees = clampf(BarrelRoot.rotation_degrees, -375, 90)
	
	LastLookingAt = LookingAt

func _on_clicked():
	if GameController.This.MouseIsOnButton: return
	_shoot()

func _shoot():
	CurrentBarrelInsetPosition = BarrelShotOffset
