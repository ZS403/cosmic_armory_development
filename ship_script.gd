extends Node2D
class_name ShipController

# # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # 
# # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # 
# # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # 

var MousePos : Vector2 = Vector2.ZERO

@onready var CanonRoot = $ShipBody/CanonRoot
@onready var BarrelRoot : Node2D = $ShipBody/CanonRoot/BarrelRoot
@onready var barrel_sprite_2d: Sprite2D = $ShipBody/CanonRoot/BarrelRoot/BarrelSprite2D

@onready var ship_body: Node2D = $ShipBody
@onready var shot_point: Node2D = $ShipBody/CanonRoot/BarrelRoot/ShotPoint
@onready var aim_line: Line2D = $ShipBody/CanonRoot/BarrelRoot/BarrelSprite2D/VisualShotPoint/AimLine
@onready var canon_animation_player: AnimationPlayer = $ShipBody/CanonRoot/CanonAnimationPlayer

static var This : ShipController = null

# # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # 
# # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # 
# # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # 

func _ready() -> void:
	This = self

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
	
	CurrentShipMoveDestination = lerpf(CurrentShipMoveDestination, 0.0, DT * 4.2)
	CurrentShipMovePosition = lerpf(CurrentShipMovePosition, CurrentShipMoveDestination, DT * 1.0)
	
	var ShootOffset = CurrentShipMovePosition
	
	SineX += ShootOffset
	ship_body.position.x = SineX
	
	var SineD = sin((TIME + 11) * 0.5) * 1.5;
	
	ship_body.rotation_degrees = SineD
	

#func _input(event):
	#if event is InputEventMouseButton:
		#print("Mouse Click/Unclick at: ", event.position)
		#if event.pressed:
			#_on_clicked()
	#elif event is InputEventMouseMotion:
	#	MousePos = event.position
		#print("Mouse Motion at: ", event.position)
	
	# Print the size of the viewport.
	#print("Viewport Resolution is: ", get_viewport().get_visible_rect().size)

# # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # 
# # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # 
# # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # 

var BarrelShotOffset = -25
var CurrentBarrelInsetPosition = 0

var ShipMoveOffset = -25
var CurrentShipMovePosition = 0
var CurrentShipMoveDestination = 0

var LastLookingAt = Vector2.ZERO

func _process_barrel_aiming(DT):
	var LookingAt = MousePos
	
	CurrentBarrelInsetPosition = lerpf(CurrentBarrelInsetPosition, 0.0, DT * 5.0)
	barrel_sprite_2d.position.x = CurrentBarrelInsetPosition
	
	if GameController.This.MouseIsOnButton:
		LookingAt = LastLookingAt
	
	#var BarrelTrans : Transform2D = BarrelRoot.global_transform
	#var RotatedTrans = BarrelTrans.looking_at(LookingAt).get_rotation()
	
	#var LerpedRotation = lerp(BarrelRoot.rotation, RotatedTrans, DT * 10.0)
	
	var SineSwing = (sin(Time.get_unix_time_from_system() * 3.2) * 40.0)
	
	BarrelRoot.rotation_degrees = SineSwing
	#BarrelRoot.rotation = LerpedRotation
	#BarrelRoot.rotation_degrees = clampf(BarrelRoot.rotation_degrees, -90, 90)
	
	LastLookingAt = LookingAt

func _on_clicked_shoot_button():
	if GameController.This.MouseIsOnButton: 
		#print("CANNOT SHOOT! mouse is on button")
		return
	
	var Shot = _can_shoot_query()
	if Shot is Projectile: 
		_shoot(Shot)
		return true

var LastShot = 0
var ShotCooldown = 0.3

func _can_shoot_query():
	if GameController.This.SELECTED_PROJECTILE is PackedScene:
		var Proj : Projectile = GameController.This.SELECTED_PROJECTILE.instantiate()
		
		if (LastShot + ShotCooldown) > Time.get_unix_time_from_system():
			return
		
		if Proj.CapResourcePrice <= GameController.This.CurrentResources:
			LastShot = Time.get_unix_time_from_system()
			return (Proj)

func _shoot(Proj : Projectile):
	#print("SHOOTING !")
	
	CurrentBarrelInsetPosition = BarrelShotOffset
	CurrentShipMoveDestination = ShipMoveOffset
	var LookingAt = shot_point.global_position
	
	GameController.This.ProjectileParent.add_child(Proj)
	
	var Velocity = CanonRoot.global_position.direction_to(LookingAt) * 1500.0 * Proj.Speed
	
	Proj.global_position = shot_point.global_position
	Proj.linear_velocity = Velocity
	Proj.InitialVelocity = Velocity
	
	GameController.This.CurrentResources -= Proj.CapResourcePrice
	
	canon_animation_player.play("shoot")
