extends StaticBody2D
class_name Explosion

@export var Position : Vector2
@export var Duration : float
@export var Radius : float
@export var Force : float

@onready var CollisionShape : CollisionShape2D = $CollisionShape2D

var Active_TimeElapsed : float = 0.0

func _ready():
	pass

func _process(DT : float):
	Active_TimeElapsed += DT
	
	if Active_TimeElapsed > Duration:
		self.queue_free()

func _physics_process(delta: float) -> void:
	
	pass

func _on_mouse_shape_entered(shape_idx: int) -> void:
	print("EXPLOSION DETECTED ENTRY")
	pass
