extends Node2D

# # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # 
# # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # 
# # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # 

var MousePos : Vector2 = Vector2.ZERO

@onready var CanonRoot = $ShipBody/CanonRoot
@onready var BarrelRoot : Node2D = $ShipBody/CanonRoot/BarrelRoot
@onready var barrel_sprite_2d: Sprite2D = $ShipBody/CanonRoot/BarrelRoot/BarrelSprite2D

# # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # 
# # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # 
# # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # 

func _ready() -> void:
	pass

func _process(DT : float) -> void:
	_process_barrel_aiming(DT)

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

func _process_barrel_aiming(DT):
	var LookingAt = MousePos
	
	if GameController.This.MouseIsOnButton:
		LookingAt = BarrelRoot.global_position + Vector2(250, 250)
	
	var BarrelTrans : Transform2D = BarrelRoot.global_transform
	var RotatedTrans = BarrelTrans.looking_at(LookingAt).get_rotation()
	
	var LerpedRotation = lerp(BarrelRoot.rotation, RotatedTrans, DT * 10.0)
	BarrelRoot.rotation = LerpedRotation
	BarrelRoot.rotation_degrees = clampf(BarrelRoot.rotation_degrees, -25, 115)
	
	CurrentBarrelInsetPosition = lerpf(CurrentBarrelInsetPosition, 0.0, DT * 5.0)
	
	barrel_sprite_2d.position.x = CurrentBarrelInsetPosition

func _on_clicked():
	CurrentBarrelInsetPosition = BarrelShotOffset
	pass

func _shoot():
	CurrentBarrelInsetPosition = BarrelShotOffset
	pass
