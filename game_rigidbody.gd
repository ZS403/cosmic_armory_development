extends RigidBody2D
class_name GameRigidBody

var CollisionShape : CollisionShape2D = null

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	CollisionShape = self.find_child("CollisionShape2D")

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
