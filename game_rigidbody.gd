extends RigidBody2D
class_name GameRigidBody

var CollisionShape : CollisionShape2D = null

var Dying = false

@export  var BrokenSprite: Sprite2D = null
@export  var DeathExplosion : Explosion = null

@export var Debug : bool = false
@export var MaxHealth : float = 5.0
@export var Health : float = 5.0:
	set(new_health):
		#if GameController.This.LOADED_TIME + 0.8 > Time.get_unix_time_from_system():
			#print("IGNORE DAMAGE!")
			#new_health = Health
		if Dying: return
		Health = clamp(new_health, 0.0, MaxHealth)
		
		if Health < 0.001:
			self.call_deferred("_situate_explosion")
			self._super_on_death()
			self.queue_free()
			
			Dying = true
			Health = 99999
			return
		
		var RatioToFullHealth = (Health / MaxHealth)
		
		#print("Health: ", Health)
		
		_set_broken_sprite(0)
		
		if RatioToFullHealth < 0.3:
			_set_broken_sprite(3)
		elif RatioToFullHealth < 0.5:
			_set_broken_sprite(2)
		elif RatioToFullHealth < 0.7:
			_set_broken_sprite(1)
	get:
		return Health

var LastFrameVelocity = Vector2.ZERO

# # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # 
# # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # 
# # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # 

const BROKEN_1 = preload("uid://dl1mq3vtuufop")
const BROKEN_2 = preload("uid://cbg28rc6grxk5")
const BROKEN_3 = preload("uid://dgenno7ti2mtc")

# # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # 
# # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # 
# # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # 

func _ready() -> void:
	CollisionShape = self.find_child("CollisionShape2D")
	
	self.body_entered.connect(_on_body_entered)
	
	_set_broken_sprite(0)

func _process(_delta: float) -> void:
	if Dying: return
	var Vel = self.linear_velocity
	if LastFrameVelocity == Vector2.ZERO: 
		LastFrameVelocity = Vel
	
	#var VelocityLength = abs(self.linear_velocity.length()) + abs(self.angular_velocity)
	#var OldVelocityLength = abs(LastFrameVelocity.length()) + abs(self.angular_velocity)
	#
	#var Diff = abs(OldVelocityLength - VelocityLength)
	#
	#if Diff > 200:
		#var ForceRatio = smoothstep(100, 1200, Diff)
		#if Debug: print(Diff)
		#
		#var Damage = ForceRatio * 45.0
		#
		#print("damage dealt: ", Damage)
		#Health -= Damage
	
	LastFrameVelocity = self.linear_velocity

# # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # 
# # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # 
# # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # 

func _set_broken_sprite(integer : int):
	if not BrokenSprite: return
	var Chosen = null
	
	if integer == 1:
		Chosen = BROKEN_1
	elif integer == 2:
		Chosen = BROKEN_2
	elif integer == 3:
		Chosen = BROKEN_3
	
	BrokenSprite.texture = Chosen

func _on_body_entered(body: Node) -> void:
	if Dying: return
	var Speed = abs(self.linear_velocity.length()) + abs(self.angular_velocity)
	
	if body is GameRigidBody:
		Speed += body.LastFrameVelocity.length()
	
	var ForceRatio = smoothstep(0, 1000, Speed)
	if Debug: print(ForceRatio)
	
	var Damage = ForceRatio * 0.1
	
	if GameController.This.LOADED_TIME + 0.5 < Time.get_unix_time_from_system():
		Health -= Damage

func _situate_explosion():
	if not DeathExplosion: return
	DeathExplosion.reparent(GameController.This.ExplosionParent, true)
	DeathExplosion._start_explosion()

# # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # 
# # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # 
# # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # # 

func _super_on_death():
	pass
