extends Area2D
class_name Explosion

# # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # 
# # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # 
# # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # 

@export var Duration : float
@export var Force : float
@export var Damage : float = 1.0
@export var FromPlayer : bool = false

@export var Anim : Sprite2D = null
@export var AnimTickSpeed : float = 0.1

@export var BlackholeVisuals : Array[Sprite2D] = []

var BEATEN_LEVELS : Array[PackedScene] = []

# # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # 
# # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # 
# # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # 

@onready var CollisionShape : CollisionShape2D = $CollisionShape2D

@export var Active = false
var Active_TimeElapsed : float = 0.0
var Active_FramesElapsed : int = 0

# # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # 
# # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # 
# # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # 

var FrameTime = 0.0

func _start_explosion():
	if Anim:
		self.visible = true
		Anim.visible = true
		Active = true
		Anim.rotation = randf() * 360.0

func _process(DT : float):
	if not Active: return
	CollisionShape.disabled = false
	Active_TimeElapsed += DT
	
	if BlackholeVisuals.size() > 0:
		var Counter = 0
		for SineThing : Sprite2D in BlackholeVisuals:
			SineThing.skew = sin((Time.get_unix_time_from_system() + (Counter * 0.4)) * 2.0) * 20.0
			SineThing.rotate(DT)
			
			Counter += 1
			SineThing.self_modulate.v -= DT * 0.2
			SineThing.self_modulate.a -= DT * 0.12
	
	FrameTime += DT
	if FrameTime > AnimTickSpeed:
		
		if Anim and Anim.visible == true: 
			if Anim.frame == 5: 
				Anim.visible = false
			else:
				Anim.frame += 1
		FrameTime = 0
	
	Active_FramesElapsed += 1
	
	if Active_TimeElapsed > Duration:
		if Active_FramesElapsed < 1: return
		if Anim and Anim.visible == true: return
		
		self.queue_free()

func _physics_process(delta: float) -> void:
	if not Active: return
	
	#var FPS = 1.0 / delta;
	
	if Active_TimeElapsed > Duration:
		return
	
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
		
		var ForceDirection = (CollidedPosition - self.global_position).normalized()
		
		RigidBody.Health -= (Damage * ClosenessToMid * delta)
		
		if FromPlayer and RigidBody is AlienRigidBody:
			RigidBody.Health -= Damage * 2.0
			ForceDirection *= 0.2
		
		#print("EXPLOSION FORCE ACTIVE!")
		
		if abs(Force) > 0.0:
			RigidBody.apply_impulse(-(ForceDirection * 300.0) * (Force) * delta, self.global_position)

# # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # 
# # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # 
# # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # 

#func _on_body_entered(body: Node2D) -> void:
	#pass
#
#func _on_body_exited(body: Node2D) -> void:
	#pass
