extends RigidBody2D
class_name Projectile

# # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # 
# # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # 
# # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # 

@onready var VisualRoot : Node2D = $VisualRoot

@export var GravityInfluence : float = 1.0
@export var InitialVelocity : Vector2 = Vector2.ZERO
@export var CollisionExplosion : Explosion

var CurrentFrameVelocity : Vector2 = Vector2.ZERO
var Collisions : int = 0

var LastFramePosition : Vector2 = Vector2.ZERO

# # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # 
# # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # 
# # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # 

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	
	pass

## Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	
	pass

func _physics_process(DT : float) -> void:
	var Diff = self.global_position - LastFramePosition
	
	CurrentFrameVelocity = Diff
	
	var LookingAt = self.global_position + Diff
	VisualRoot.look_at(LookingAt)
	
	LastFramePosition = self.global_position

func _on_body_shape_entered(body_rid: RID, Body : Node, body_shape_index: int, local_shape_index: int) -> void:
	print(Body.name)
	
	pass 

# # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # 
# # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # 
# # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # 

func _super_on_fire():
	pass

func _super_on_process(DT : float):
	pass

func _super_on_physics_process(DT : float):
	pass

func _super_on_collision(Body : Node):
	print("COLLIDED !!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!")
	pass
