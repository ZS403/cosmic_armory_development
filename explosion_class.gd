extends Area2D
class_name Explosion

# # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # 
# # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # 
# # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # 

@export var Duration : float
@export var Force : float
@export var Damage : float = 1.0

@export var Anim : Sprite2D = null

# # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # 
# # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # 
# # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # 

@onready var CollisionShape : CollisionShape2D = $CollisionShape2D

var Active = false
var Active_TimeElapsed : float = 0.0
var Active_FramesElapsed : int = 0

# # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # 
# # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # 
# # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # 

func _ready() -> void:
	if Anim:
		Anim.visible = true

var FrameTime = 0.0
var AnimFramePoint = 0.1

func _process(DT : float):
	if not Active: return
	CollisionShape.disabled = false
	Active_TimeElapsed += DT
	
	Active_FramesElapsed += 1
	
	if Active_TimeElapsed > Duration:
		if Active_FramesElapsed < 1: return
		self.queue_free()
	
	FrameTime += DT
	if FrameTime > AnimFramePoint:
		if Anim: 
			Anim.frame += 1
			FrameTime = 0

func _physics_process(delta: float) -> void:
	if not Active: return
	
	var FPS = 1.0 / delta;
	
	for RBody : RigidBody2D in self.get_overlapping_bodies():
		if RBody is not GameRigidBody: continue
		var RigidBody : GameRigidBody = RBody
		#var CollidedPositions = CollisionShape.shape.collide_and_get_contacts(
			#self.global_transform, 
			#RigidBody.CollisionShape.shape, 
			#RigidBody.CollisionShape.global_transform)
		#
		var CollidedPosition = RigidBody.global_position
		
		#for CollidedPosition : Vector2 in CollidedPositions:
		var Distance = self.global_position.distance_to(CollidedPosition)
		var ClosenessToMid = smoothstep(CollisionShape.shape.radius, 0.0, Distance)
		
		var Direction = (CollidedPosition - self.global_position)
		
		RigidBody.Health -= (Damage * ClosenessToMid)
		
		print("EXPLOSION FORCE ACTIVE!")
		
		RigidBody.apply_impulse(Direction * (Force), self.global_position)

# # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # 
# # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # 
# # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # 

#func _on_body_entered(body: Node2D) -> void:
	#pass
#
#func _on_body_exited(body: Node2D) -> void:
	#pass
