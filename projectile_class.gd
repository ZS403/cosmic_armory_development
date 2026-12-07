extends RigidBody2D
class_name Projectile

# # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # 
# # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # 
# # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # 

@onready var VisualRoot : Node2D = $VisualRoot

# # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # 
# # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # 
# # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # 

#@onready var VisualRoot : Node2D = $VisualRoot

# # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # 
# # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # 
# # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # 

@export var Weight : float = 1.0
@export var GravityInfluence : float = 1.0

@export var Speed : float = 1.0
@export var Force : float = 1.0
@export var Damage : float = 4.0
@export var Lifetime : float = 15.0

@export var Spin : float = 0
@export var InitialVelocity : Vector2 = Vector2.ZERO
@export var CollisionExplosion : Explosion
@export var ConstantExplosion : Explosion
@export var CollisionLimit : int = 1

@export var CapName : String = ""
@export var CapDesc : String = ""

@export var CapResourcePrice : int = 1
@export var CapArt : Texture = null
@export var CapColor : Color = Color.ANTIQUE_WHITE

@onready var timer: Timer = $Timer

# # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # 
# # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # 
# # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # 

var CurrentFrameVelocity : Vector2 = Vector2.ZERO
var Collisions : int = 0

var LastFramePosition : Vector2 = Vector2.ZERO

# # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # 
# # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # 
# # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # 

func _ready() -> void:
	self.mass = Weight
	self.gravity_scale = GravityInfluence
	
	if abs(Spin) > 0.1:
		VisualRoot.rotation = randf() * 360.0
	else:
		var LookingAt = self.global_position + InitialVelocity
		VisualRoot.look_at(LookingAt)
	
	timer.wait_time = Lifetime
	timer.start()
	
	if ConstantExplosion:
		#self._situate_explosion()
		ConstantExplosion.reparent(GameController.This.ExplosionParent, true)
		ConstantExplosion._start_explosion()
		ConstantExplosion.FromPlayer = true

var ResetConstantExplosionTime = 0.0

func _physics_process(DT : float) -> void:
	var Diff = self.global_position - LastFramePosition
	
	if ConstantExplosion:
		ConstantExplosion.global_position = self.global_position
		
		if ResetConstantExplosionTime + 0.35 < Time.get_unix_time_from_system():
			ConstantExplosion.Anim.frame = 0
			ResetConstantExplosionTime = Time.get_unix_time_from_system()
	
	CurrentFrameVelocity = Diff
	
	if abs(Spin) > 0.1:
		VisualRoot.rotate(Spin * DT)
	else:
		var LookingAt = self.global_position + Diff
		VisualRoot.look_at(LookingAt)
	
	LastFramePosition = self.global_position

# # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # 
# # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # 
# # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # 

func _on_body_shape_entered(_body_rid: RID, Body : Node, _body_shape_index: int, _local_shape_index: int) -> void:
	if Body is GameRigidBody: 
		Body.apply_impulse(-CurrentFrameVelocity.normalized() * Force, self.global_position)
		Body.Health -= (Damage)
	
	self.Collisions += 1
	
	if self.Collisions >= CollisionLimit:
		_death_sequence()

func _death_sequence():
	if CollisionExplosion:
		CollisionExplosion.Active = true
		self.call_deferred("_situate_explosion")
		self.queue_free()

func _situate_explosion():
	CollisionExplosion.reparent(GameController.This.ExplosionParent, true)
	CollisionExplosion._start_explosion()
	CollisionExplosion.FromPlayer = true

func _on_timer_timeout() -> void:
	_death_sequence()

# # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # 
# # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # 
# # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # 

func _super_on_fire():
	pass

func _super_on_process(_DT : float):
	pass

func _super_on_physics_process(_DT : float):
	pass

func _super_on_collision(_Body : Node):
	pass
