extends Area2D
class_name Explosion

# # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # 
# # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # 
# # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # 

@export var Duration : float
@export var Force : float

# # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # 
# # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # 
# # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # 

@onready var CollisionShape : CollisionShape2D = $CollisionShape2D

var Active = false
var Active_TimeElapsed : float = 0.0

# # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # 
# # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # 
# # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # 

func _process(DT : float):
	if not Active: return
	CollisionShape.disabled = false
	Active_TimeElapsed += DT
	
	if Active_TimeElapsed > Duration:
		self.queue_free()

func _physics_process(delta: float) -> void:
	if not Active: return
	
	for RigidBody : RigidBody2D in self.get_overlapping_bodies():
		if RigidBody is not GameRigidBody: continue
		
		var CollidedPosition : Vector2 = CollisionShape.shape.collide_and_get_contacts(
			self.global_transform, 
			RigidBody.CollisionShape.shape, 
			RigidBody.CollisionShape.global_transform).get(0)
		
		if CollidedPosition:
			var Distance = self.global_position.distance_to(CollidedPosition)
			#var ClosenessToMid = smoothstep(CollisionShape.shape.radius, 0.0, Distance)
			var Direction = (CollidedPosition - self.global_position)
			
			print("EXPLOSION FORCE ACTIVE!")
			
			RigidBody.apply_force(Direction * (Force * delta), self.global_position)

# # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # 
# # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # 
# # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # 

#func _on_body_entered(body: Node2D) -> void:
	#pass
#
#func _on_body_exited(body: Node2D) -> void:
	#pass
